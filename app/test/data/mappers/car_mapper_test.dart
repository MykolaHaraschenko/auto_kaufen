import 'package:app/data/mappers/car_mapper.dart';
import 'package:app/data/models/car_dto.dart';
import 'package:app/domain/models/equipment.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/utils/app_exception.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('car survives domain → JSON → domain (compare snapshots)', () {
    final car = testCar(
      previousPriceEur: 19990,
      equipment: const [
        Equipment(
          id: 'tempomat',
          category: EquipmentCategory.comfort,
          group: 'Fahren & Parken',
          name: 'Tempomat',
        ),
      ],
    );
    final json = car.toDto().toJson();
    expect(json['consumption_l100km'], 5.4);
    expect(json['price_eur'], 18990);
    expect(CarDto.fromJson(json).toDomain(), car);
  });

  test('electric car without consumption', () {
    final ev = testCar(fuel: Fuel.electric, consumption: null);
    expect(CarDto.fromJson(ev.toDto().toJson()).toDomain(), ev);
  });

  test('snapshot saved by an older app version still loads', () {
    final json = testCar().toDto().toJson()
      ..remove('equipment')
      ..remove('seller_type')
      ..remove('seller_phone');
    final car = CarDto.fromJson(json).toDomain();
    expect(car.equipment, isEmpty);
    expect(car.sellerPhone, isEmpty);
  });

  test('unknown equipment category goes to «Weiteres»', () {
    final json = testCar().toDto().toJson()
      ..['equipment'] = [
        {'id': 'x', 'category': 'new', 'group': '', 'name': 'Neu'},
      ];
    expect(
      CarDto.fromJson(json).toDomain().equipment.single.category,
      EquipmentCategory.other,
    );
  });

  test('unknown fuel → ParsingException', () {
    final json = testCar().toDto().toJson()..['fuel'] = 'steam';
    expect(
      () => CarDto.fromJson(json).toDomain(),
      throwsA(isA<ParsingException>()),
    );
  });
}
