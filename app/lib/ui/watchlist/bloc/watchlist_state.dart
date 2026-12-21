part of 'watchlist_cubit.dart';

enum WatchlistStatus { initial, loading, success, failure }

/// A price alert together with the current car data.
final class WatchlistItem extends Equatable {
  const WatchlistItem({
    required this.entry,
    required this.car,
    this.minSavingEur = 0,
  });

  final WatchlistEntry entry;
  final Car car;

  /// Smaller price drops are not reported. 0 = report every change.
  final int minSavingEur;

  /// Current price minus price at subscribe time. Negative = cheaper.
  int get changeSinceSubscribeEur => car.priceEur - entry.priceAtSubscribeEur;

  /// Something to report since the user last looked → red dot: sold, or
  /// a price change that is big enough.
  bool get isUnread {
    if (car.isSold != entry.lastSeenSold) return true;
    final saving = entry.lastSeenPriceEur - car.priceEur;
    return minSavingEur == 0 ? saving != 0 : saving >= minSavingEur;
  }

  @override
  List<Object?> get props => [entry, car, minSavingEur];
}

final class WatchlistState extends Equatable {
  const WatchlistState({
    this.status = WatchlistStatus.initial,
    this.entries = const [],
    this.cars = const {},
    this.permissionGranted = true,
    this.minSavingEur = 0,
  });

  final WatchlistStatus status;

  /// Saved alerts, oldest first.
  final List<WatchlistEntry> entries;

  /// Current car data by id. A car missing here is not shown.
  final Map<String, Car> cars;

  /// `false` → banner «Benachrichtigungen sind deaktiviert».
  final bool permissionGranted;

  /// «Mindest-Ersparnis» from the settings.
  final int minSavingEur;

  bool isWatched(String carId) => entries.any((e) => e.carId == carId);

  /// Newest alert first, sold cars last.
  List<WatchlistItem> get items {
    final list = [
      for (final e in entries.reversed)
        if (cars[e.carId] case final car?)
          WatchlistItem(entry: e, car: car, minSavingEur: minSavingEur),
    ];
    final available = list.where((i) => !i.car.isSold);
    final sold = list.where((i) => i.car.isSold);
    return [...available, ...sold];
  }

  bool get hasUnread => items.any((i) => i.isUnread);

  WatchlistState copyWith({
    WatchlistStatus? status,
    List<WatchlistEntry>? entries,
    Map<String, Car>? cars,
    bool? permissionGranted,
    int? minSavingEur,
  }) =>
      WatchlistState(
        status: status ?? this.status,
        entries: entries ?? this.entries,
        cars: cars ?? this.cars,
        permissionGranted: permissionGranted ?? this.permissionGranted,
        minSavingEur: minSavingEur ?? this.minSavingEur,
      );

  @override
  List<Object?> get props =>
      [status, entries, cars, permissionGranted, minSavingEur];
}
