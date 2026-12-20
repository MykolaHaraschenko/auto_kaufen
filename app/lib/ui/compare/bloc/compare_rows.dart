import 'package:app/domain/models/car.dart';

/// Rows of the compare table, top to bottom.
enum CompareRow {
  price(Best.lowest),
  year(Best.highest),
  mileage(Best.lowest),
  fuel(null),
  transmission(null),
  power(Best.highest),
  consumption(Best.lowest);

  CompareRow(this.best);

  /// Which value wins «✓ Bestwert». `null`: no best value (fuel, gearbox).
  final Best? best;

  /// Value used to compare cars. `null` = unknown (consumption of an EV).
  Object? valueOf(Car car) => switch (this) {
        CompareRow.price => car.priceEur,
        CompareRow.year => car.firstRegistrationYear,
        CompareRow.mileage => car.mileageKm,
        CompareRow.fuel => car.fuel,
        CompareRow.transmission => car.transmission,
        CompareRow.power => car.powerPs,
        CompareRow.consumption => car.consumptionL100km,
      };

  /// True when every car has the same value – hidden by «Nur Unterschiede».
  bool allEqual(List<Car> cars) => cars.map(valueOf).toSet().length <= 1;

  /// Indexes of the cars with the best value. Ties all win. Empty when the
  /// row has no best value or all known values are the same.
  Set<int> bestIndexes(List<Car> cars) {
    final best = this.best;
    if (best == null) return const {};
    final values = [for (final c in cars) valueOf(c) as num?];
    final known = values.whereType<num>().toList();
    if (known.toSet().length < 2) return const {};
    final target = known.reduce(
      (a, b) => switch (best) {
        Best.lowest => a < b ? a : b,
        Best.highest => a > b ? a : b,
      },
    );
    return {
      for (var i = 0; i < values.length; i++)
        if (values[i] == target) i,
    };
  }
}

enum Best { lowest, highest }
