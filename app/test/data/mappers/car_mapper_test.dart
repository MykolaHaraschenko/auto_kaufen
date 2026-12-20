import 'package:app/data/mappers/car_mapper.dart';
import 'package:app/data/models/car_dto.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/utils/app_exception.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('car survives domain → JSON → domain (compare snapshots)', () {
    final car = testCar(previousPriceEur: 19990);
    final json = car.toDto().toJson();
    expect(json['consumption_l100km'], 5.4);
    expect(json['price_eur'], 18990);
    expect(CarDto.fromJson(json).toDomain(), car);
  });

  test('electric car without consumption', () {
    final ev = testCar(fuel: Fuel.electric, consumption: null);
    expect(CarDto.fromJson(ev.toDto().toJson()).toDomain(), ev);
  });

  test('unknown fuel → ParsingException', () {
    final json = testCar().toDto().toJson()..['fuel'] = 'steam';
    expect(
      () => CarDto.fromJson(json).toDomain(),
      throwsA(isA<ParsingException>()),
    );
  });
}
