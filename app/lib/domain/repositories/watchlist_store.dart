import 'package:app/domain/models/watchlist_entry.dart';

/// Local storage of price alerts. Will move to the backend together with
/// real push notifications.
abstract interface class WatchlistStore {
  /// Saved alerts, oldest first. Empty if nothing is saved.
  Future<List<WatchlistEntry>> read();

  Future<void> write(List<WatchlistEntry> entries);

  /// Whether the «Preisalarm» explanation sheet was already confirmed.
  Future<bool> hasSeenExplanation();

  Future<void> markExplanationSeen();
}
