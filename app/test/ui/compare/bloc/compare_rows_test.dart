import 'package:app/domain/models/fuel.dart';
import 'package:app/ui/compare/bloc/compare_rows.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fixtures.dart';

void main() {
  final golf = testCar();
  final octavia = testCar(
    id: '2',
    priceEur: 21450,
    year: 2020,
    mileageKm: 62400,
    powerPs: 150,
    consumption: 5.8,
  );
  final mazda = testCar(
    id: '3',
    priceEur: 19750,
    year: 2020,
    mileageKm: 54200,
    powerPs: 122,
    consumption: 5.9,
  );
  final cars = [golf, octavia, mazda];

  test('best values follow the direction of each row', () {
    expect(CompareRow.price.bestIndexes(cars), {0});
    expect(CompareRow.year.bestIndexes(cars), {1, 2}); // tie: both win
    expect(CompareRow.mileage.bestIndexes(cars), {2});
    expect(CompareRow.power.bestIndexes(cars), {1});
    expect(CompareRow.consumption.bestIndexes(cars), {0});
    expect(CompareRow.fuel.bestIndexes(cars), isEmpty);
  });

  test('no best value when all are equal', () {
    expect(CompareRow.price.bestIndexes([golf, golf]), isEmpty);
  });

  test('unknown consumption (EV) is skipped', () {
    final ev = testCar(id: '9', fuel: Fuel.electric, consumption: null);
    expect(CompareRow.consumption.bestIndexes([ev, golf, octavia]), {1});
  });

  test('allEqual drives «Nur Unterschiede»', () {
    expect(CompareRow.fuel.allEqual(cars), isTrue);
    expect(CompareRow.transmission.allEqual(cars), isTrue);
    expect(CompareRow.price.allEqual(cars), isFalse);
  });
}
