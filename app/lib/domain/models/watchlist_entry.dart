import 'package:freezed_annotation/freezed_annotation.dart';

part 'watchlist_entry.freezed.dart';

/// One price alert («Preisalarm») the user subscribed to.
@freezed
abstract class WatchlistEntry with _$WatchlistEntry {
  const factory WatchlistEntry({
    required String carId,
    required int priceAtSubscribeEur, // → «↓ 800 € seit Abo»
    required DateTime subscribedAt,
    required int lastSeenPriceEur, // differs from current → unread dot
    @Default(false) bool lastSeenSold,
  }) = _WatchlistEntry;
}
