import 'dart:async';

import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/watchlist_entry.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/domain/repositories/watchlist_store.dart';
import 'package:app/domain/services/notification_permission_service.dart';
import 'package:app/utils/app_exception.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'watchlist_state.dart';

/// Global price alerts («Merkliste»). Provided above the router, so the
/// nav dot, the card bell and the details button share one state.
class WatchlistCubit extends Cubit<WatchlistState> {
  WatchlistCubit(
    this._repository,
    this._store,
    this._permission, {
    int minSavingEur = 0,
    DateTime Function()? now,
  })  : _now = now ?? DateTime.now,
        super(WatchlistState(minSavingEur: minSavingEur));

  final CarRepository _repository;
  final WatchlistStore _store;
  final NotificationPermissionService _permission;
  final DateTime Function() _now;

  /// First load, pull-to-refresh and «Erneut versuchen».
  ///
  /// Cars already on screen stay while refreshing; a failed refresh then
  /// keeps them (status failure + cars → SnackBar instead of full error).
  Future<void> load() async {
    emit(state.copyWith(status: WatchlistStatus.loading));
    try {
      final (entries, granted) = await (
        _store.read(),
        _permission.isGranted(),
      ).wait;
      if (isClosed) return;
      emit(state.copyWith(entries: entries, permissionGranted: granted));

      final cars = await Future.wait([
        for (final e in entries)
          _repository
              .getById(e.carId)
              .then<Car?>((c) => c)
              // Listing removed from the API: nothing left to watch.
              .onError<NotFoundException>((_, _) => null),
      ]);
      if (isClosed) return;
      emit(
        state.copyWith(
          status: WatchlistStatus.success,
          cars: {for (final c in cars.nonNulls) c.id: c},
        ),
      );
    } on Object {
      // AppException from the API, ParallelWaitError or storage errors.
      if (!isClosed) emit(state.copyWith(status: WatchlistStatus.failure));
    }
  }

  bool isWatched(String carId) => state.isWatched(carId);

  /// Before the very first alert the explanation sheet is shown.
  Future<bool> needsExplanation() async {
    try {
      return !await _store.hasSeenExplanation();
    } on Object {
      return true;
    }
  }

  /// User tapped «Weiter» in the explanation sheet.
  Future<void> explanationAccepted() async {
    try {
      await _store.markExplanationSeen();
      final granted = await _permission.request();
      if (!isClosed) emit(state.copyWith(permissionGranted: granted));
    } on Object {
      // The alert still works locally; the banner tells about permission.
    }
  }

  /// Push switch in the settings: asks for the permission. Once the
  /// system refuses to ask again, only its own settings page helps.
  Future<void> enableNotifications() async {
    try {
      var granted = await _permission.request();
      if (!granted) {
        await _permission.openSettings();
        granted = await _permission.isGranted();
      }
      if (!isClosed) emit(state.copyWith(permissionGranted: granted));
    } on Object {
      // The switch simply stays off.
    }
  }

  /// «Mindest-Ersparnis» was changed in the settings.
  void minSavingChanged(int eur) => emit(state.copyWith(minSavingEur: eur));

  /// Returns `false` if the alert could not be saved.
  Future<bool> subscribe(Car car) async {
    if (isWatched(car.id)) return true;
    final entry = WatchlistEntry(
      carId: car.id,
      priceAtSubscribeEur: car.priceEur,
      subscribedAt: _now(),
      lastSeenPriceEur: car.priceEur,
      lastSeenSold: car.isSold,
    );
    return await _save(
      entries: [...state.entries, entry],
      cars: {...state.cars, car.id: car},
    );
  }

  /// Returns the removed entry for «Rückgängig», or `null` if saving
  /// failed (the alert stays).
  Future<WatchlistEntry?> unsubscribe(String carId) async {
    final index = state.entries.indexWhere((e) => e.carId == carId);
    if (index < 0) return null;
    final removed = state.entries[index];
    final ok = await _save(entries: [...state.entries]..removeAt(index));
    return ok ? removed : null;
  }

  /// «Rückgängig» after [unsubscribe]. [car] fills the list without a
  /// reload if it was dropped meanwhile.
  Future<bool> restore(WatchlistEntry entry, {Car? car}) async {
    if (isWatched(entry.carId)) return true;
    return await _save(
      entries: [...state.entries, entry]
        ..sort((a, b) => a.subscribedAt.compareTo(b.subscribedAt)),
      cars: car == null ? null : {...state.cars, car.id: car},
    );
  }

  /// User opened the car: its change is no longer «unread».
  Future<void> markSeen(String carId) async {
    final car = state.cars[carId];
    final item = state.items.where((i) => i.car.id == carId).firstOrNull;
    if (car == null || item == null || !item.isUnread) return;
    await _save(
      entries: [
        for (final e in state.entries)
          if (e.carId == carId)
            e.copyWith(
              lastSeenPriceEur: car.priceEur,
              lastSeenSold: car.isSold,
            )
          else
            e,
      ],
    );
  }

  /// Optimistic update, rolled back when the store fails.
  Future<bool> _save({
    required List<WatchlistEntry> entries,
    Map<String, Car>? cars,
  }) async {
    final previous = state;
    emit(state.copyWith(entries: entries, cars: cars));
    try {
      await _store.write(entries);
      return true;
    } on Object {
      if (!isClosed) emit(previous);
      return false;
    }
  }
}
