part of 'watchlist_cubit.dart';

enum WatchlistStatus { initial, loading, success, failure }

/// A price alert together with the current car data.
final class WatchlistItem extends Equatable {
  const WatchlistItem({required this.entry, required this.car});

  final WatchlistEntry entry;
  final Car car;

  /// Current price minus price at subscribe time. Negative = cheaper.
  int get changeSinceSubscribeEur => car.priceEur - entry.priceAtSubscribeEur;

  /// Price or «sold» changed since the user last looked → blue dot.
  bool get isUnread =>
      car.priceEur != entry.lastSeenPriceEur ||
      car.isSold != entry.lastSeenSold;

  @override
  List<Object?> get props => [entry, car];
}

final class WatchlistState extends Equatable {
  const WatchlistState({
    this.status = WatchlistStatus.initial,
    this.entries = const [],
    this.cars = const {},
    this.permissionGranted = true,
  });

  final WatchlistStatus status;

  /// Saved alerts, oldest first.
  final List<WatchlistEntry> entries;

  /// Current car data by id. A car missing here is not shown.
  final Map<String, Car> cars;

  /// `false` → banner «Benachrichtigungen sind deaktiviert».
  final bool permissionGranted;

  bool isWatched(String carId) => entries.any((e) => e.carId == carId);

  /// Newest alert first, sold cars last.
  List<WatchlistItem> get items {
    final list = [
      for (final e in entries.reversed)
        if (cars[e.carId] case final car?) WatchlistItem(entry: e, car: car),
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
  }) =>
      WatchlistState(
        status: status ?? this.status,
        entries: entries ?? this.entries,
        cars: cars ?? this.cars,
        permissionGranted: permissionGranted ?? this.permissionGranted,
      );

  @override
  List<Object?> get props => [status, entries, cars, permissionGranted];
}
