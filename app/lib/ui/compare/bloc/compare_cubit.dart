import 'dart:async';

import 'package:app/domain/models/car.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/domain/repositories/compare_store.dart';
import 'package:app/utils/app_exception.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'compare_state.dart';

/// Global compare list (max. [maxCars]). Provided above the router.
///
/// Cars are saved as snapshots, so the list survives restarts and works
/// offline; [load] refreshes them from the API when it can.
class CompareCubit extends Cubit<CompareState> {
  CompareCubit(this._repository, this._store) : super(const CompareState());

  final CarRepository _repository;
  final CompareStore _store;

  static const maxCars = 4;

  /// Reads the saved list, then refreshes prices and «sold» in the
  /// background. A car that can't be refreshed keeps its snapshot.
  Future<void> load() async {
    emit(state.copyWith(status: CompareStatus.loading));
    final List<Car> saved;
    try {
      saved = await _store.read();
    } on Object {
      if (!isClosed) emit(state.copyWith(status: CompareStatus.failure));
      return;
    }
    if (isClosed) return;
    emit(state.copyWith(status: CompareStatus.ready, cars: saved));
    if (saved.isEmpty) return;

    final fresh = await Future.wait([
      for (final car in saved)
        _repository
            .getById(car.id)
            .then<Car?>((c) => c)
            .onError<AppException>((_, _) => null),
    ]);
    if (isClosed) return;
    final byId = {for (final c in fresh.nonNulls) c.id: c};
    // The user may have changed the list while we were loading.
    final updated = [for (final c in state.cars) byId[c.id] ?? c];
    emit(state.copyWith(cars: updated));
    await _persist();
  }

  bool contains(String id) => state.contains(id);

  CompareAddResult add(Car car) {
    if (contains(car.id)) return const CompareAlreadyAdded();
    if (state.cars.length >= maxCars) return const CompareLimitReached();
    final cars = [...state.cars, car];
    emit(state.copyWith(cars: cars));
    unawaited(_persist());
    return CompareAdded(cars.length);
  }

  /// Returns the removed car, for «Rückgängig».
  Car? remove(String id) {
    final index = state.cars.indexWhere((c) => c.id == id);
    if (index < 0) return null;
    final removed = state.cars[index];
    emit(state.copyWith(cars: [...state.cars]..removeAt(index)));
    unawaited(_persist());
    return removed;
  }

  /// «Vergleichsliste leeren». Returns the removed cars for «Rückgängig».
  List<Car> clear() {
    final removed = state.cars;
    emit(state.copyWith(cars: const []));
    unawaited(_persist());
    return removed;
  }

  void onlyDifferencesChanged({required bool value}) =>
      emit(state.copyWith(onlyDifferences: value));

  /// Saving is best effort: the list in memory is still right, and the
  /// next change tries again.
  Future<void> _persist() async {
    try {
      await _store.write(state.cars);
    } on Object {
      // ignore
    }
  }
}

/// Answer of [CompareCubit.add], shown as a SnackBar.
sealed class CompareAddResult extends Equatable {
  const CompareAddResult();

  @override
  List<Object?> get props => [];
}

/// «Zum Vergleich hinzugefügt (2/4)»
final class CompareAdded extends CompareAddResult {
  const CompareAdded(this.count);
  final int count;

  @override
  List<Object?> get props => [count];
}

final class CompareAlreadyAdded extends CompareAddResult {
  const CompareAlreadyAdded();
}

/// «Maximal 4 Fahrzeuge vergleichen»
final class CompareLimitReached extends CompareAddResult {
  const CompareLimitReached();
}
