import 'package:app/domain/models/car.dart';

/// Local storage of the compare list. Keeps whole cars, not only ids, so
/// the compare screen works offline.
abstract interface class CompareStore {
  /// Saved cars in the order they were added. Empty if nothing is saved.
  Future<List<Car>> read();

  Future<void> write(List<Car> cars);
}
