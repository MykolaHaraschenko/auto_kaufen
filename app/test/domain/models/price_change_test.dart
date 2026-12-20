import 'package:app/domain/models/price_change.dart';
import 'package:app/domain/models/price_point.dart';
import 'package:flutter_test/flutter_test.dart';

PricePoint _p(int month, int day, int price) =>
    PricePoint(date: DateTime(2026, month, day), priceEur: price);

void main() {
  final now = DateTime(2026, 12, 20, 15);

  test('drop inside the window: delta and day of the first change', () {
    final change = PriceChange.fromHistory(
      [
        _p(10, 20, 20190),
        _p(11, 18, 20190), // last point before the window start (20.11.)
        _p(11, 25, 20190),
        _p(12, 1, 19490),
        _p(12, 10, 18990),
      ],
      now: now,
    );
    expect(change.deltaEur, -1200);
    expect(change.since, DateTime(2026, 12));
    expect(change.isDrop, isTrue);
  });

  test('changes before the window are ignored', () {
    final change = PriceChange.fromHistory(
      [_p(10, 1, 25000), _p(10, 10, 21000), _p(12, 19, 21000)],
      now: now,
    );
    expect(change, PriceChange.unchanged);
  });

  test('rise is positive', () {
    final change = PriceChange.fromHistory(
      [_p(12, 1, 10000), _p(12, 5, 10500)],
      now: now,
    );
    expect(change.deltaEur, 500);
    expect(change.isRise, isTrue);
    expect(change.since, DateTime(2026, 12, 5));
  });

  test('fewer than two points → unchanged', () {
    expect(PriceChange.fromHistory(const [], now: now), PriceChange.unchanged);
    expect(
      PriceChange.fromHistory([_p(12, 1, 1)], now: now),
      PriceChange.unchanged,
    );
  });
}
