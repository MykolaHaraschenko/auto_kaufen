import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/paged.dart';
import 'package:app/domain/models/price_point.dart';
import 'package:app/domain/models/search_filter.dart';

/// Source of car listings. Implemented by the Go API repository.
///
/// All methods throw `AppException` subclasses on failure.
abstract interface class CarRepository {
  /// One page of cars matching [filter]. [page] starts at 1.
  Future<Paged<Car>> search(
    SearchFilter filter, {
    int page = 1,
    int pageSize = 20,
  });

  /// Number of matches – for «128 Fahrzeuge anzeigen» in the filter sheet.
  Future<int> count(SearchFilter filter);

  /// Throws `NotFoundException` if there is no car with [id].
  Future<Car> getById(String id);

  /// Daily prices, oldest first, ending with the current price.
  Future<List<PricePoint>> priceHistory(String id);

  /// Message to the seller («Auto anfragen»). Fails for a sold car.
  Future<void> sendInquiry(String id, String message);

  /// All makes, sorted – for the «Marke» filter.
  Future<List<String>> makes();

  /// Models of the given [makes], sorted – for the «Modell» filter.
  Future<List<String>> models(Set<String> makes);
}
