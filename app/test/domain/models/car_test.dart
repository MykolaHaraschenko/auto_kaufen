import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:flutter_test/flutter_test.dart';

Car _car({int price = 18990, int? previous, String variant = '1.5 TSI'}) => Car(
      id: '1', make: 'VW', model: 'Golf', variant: variant,
      priceEur: price, previousPriceEur: previous,
      firstRegistrationYear: 2019, mileageKm: 85000,
      fuel: Fuel.petrol, transmission: Transmission.automatic,
      powerPs: 150, color: 'Blau', city: 'Berlin',
      imageUrls: const [], description: '', isSold: false,
      listedAt: DateTime(2026, 12),
    );

void main() {
  group('priceDropEur', () {
    test('returns difference when price dropped', () {
      expect(_car(price: 18000, previous: 18500).priceDropEur, 500);
    });
    test('is null when price rose', () {
      expect(_car(price: 19000, previous: 18500).priceDropEur, isNull);
    });
    test('is null without previous price', () {
      expect(_car().priceDropEur, isNull);
    });
  });

  test('title has no trailing space when variant is empty', () {
    expect(_car(variant: '').title, 'VW Golf');
  });
}
