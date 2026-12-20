import 'package:app/domain/models/price_point.dart';
import 'package:equatable/equatable.dart';

/// How the price moved within a time window: «↓ 1.200 € seit 12.11.».
final class PriceChange extends Equatable {
  const PriceChange({required this.deltaEur, required this.since});

  /// Change over the last [days] days of [history] (oldest first).
  ///
  /// The reference price is the last known price on or before the window
  /// start; if the history starts inside the window, its first point.
  factory PriceChange.fromHistory(
    List<PricePoint> history, {
    required DateTime now,
    int days = 30,
  }) {
    if (history.length < 2) return unchanged;
    final start = DateTime(now.year, now.month, now.day - days);

    var refIndex = 0;
    for (var i = 0; i < history.length; i++) {
      if (history[i].date.isAfter(start)) break;
      refIndex = i;
    }

    final reference = history[refIndex].priceEur;
    final delta = history.last.priceEur - reference;
    if (delta == 0) return unchanged;

    DateTime? since;
    for (var i = refIndex + 1; i < history.length; i++) {
      if (history[i].priceEur != history[i - 1].priceEur) {
        since = history[i].date;
        break;
      }
    }
    return PriceChange(deltaEur: delta, since: since);
  }

  /// Current price minus the price at the start of the window.
  /// Negative = cheaper, `0` = unchanged.
  final int deltaEur;

  /// Day of the first price change in the window. `null` when unchanged.
  final DateTime? since;

  static const unchanged = PriceChange(deltaEur: 0, since: null);

  bool get isDrop => deltaEur < 0;
  bool get isRise => deltaEur > 0;
  bool get isUnchanged => deltaEur == 0;

  @override
  List<Object?> get props => [deltaEur, since];
}
