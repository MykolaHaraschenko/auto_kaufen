import 'dart:convert';

import 'package:app/domain/models/watchlist_entry.dart';
import 'package:app/domain/repositories/watchlist_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [WatchlistStore] in shared_preferences.
final class WatchlistStorePrefs implements WatchlistStore {
  WatchlistStorePrefs(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const _entriesKey = 'watchlist.entries.v1';
  static const _explanationKey = 'watchlist.explanationSeen';

  @override
  Future<List<WatchlistEntry>> read() async {
    final raw = await _prefs.getString(_entriesKey);
    if (raw == null) return const [];
    try {
      return [
        for (final e in jsonDecode(raw) as List<dynamic>)
          fromJson(e as Map<String, dynamic>),
      ];
    } on Object {
      await _prefs.remove(_entriesKey);
      return const [];
    }
  }

  @override
  Future<void> write(List<WatchlistEntry> entries) => _prefs.setString(
        _entriesKey,
        jsonEncode([for (final e in entries) toJson(e)]),
      );

  @override
  Future<bool> hasSeenExplanation() async =>
      await _prefs.getBool(_explanationKey) ?? false;

  @override
  Future<void> markExplanationSeen() => _prefs.setBool(_explanationKey, true);

  static Map<String, dynamic> toJson(WatchlistEntry e) => {
        'car_id': e.carId,
        'price_at_subscribe_eur': e.priceAtSubscribeEur,
        'subscribed_at': e.subscribedAt.toUtc().toIso8601String(),
        'last_seen_price_eur': e.lastSeenPriceEur,
        'last_seen_sold': e.lastSeenSold,
      };

  static WatchlistEntry fromJson(Map<String, dynamic> j) => WatchlistEntry(
        carId: j['car_id'] as String,
        priceAtSubscribeEur: j['price_at_subscribe_eur'] as int,
        subscribedAt: DateTime.parse(j['subscribed_at'] as String).toLocal(),
        lastSeenPriceEur: j['last_seen_price_eur'] as int,
        lastSeenSold: j['last_seen_sold'] as bool? ?? false,
      );
}
