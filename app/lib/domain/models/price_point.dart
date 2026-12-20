import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_point.freezed.dart'; // (1)

/// Price of a car on a given day. Used for the price history chart.
@freezed // (2)
abstract class PricePoint with _$PricePoint { // (3)
  const factory PricePoint({ // (4)
    required DateTime date,
    required int priceEur,
  }) = _PricePoint; // (5)
}
