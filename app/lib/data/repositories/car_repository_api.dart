import 'package:app/data/mappers/car_mapper.dart';
import 'package:app/data/models/car_dto.dart';
import 'package:app/data/models/paged_dto.dart';
import 'package:app/data/models/price_point_dto.dart';
import 'package:app/data/services/api_client.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/paged.dart';
import 'package:app/domain/models/price_point.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/sort_order.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/utils/app_exception.dart';

typedef _Json = Map<String, dynamic>;

/// [CarRepository] backed by the Go API.
final class CarRepositoryApi implements CarRepository {
  CarRepositoryApi(this._api);

  final ApiClient _api;

  @override
  Future<Paged<Car>> search(
    SearchFilter filter, {
    int page = 1,
    int pageSize = 20,
  }) =>
      _parse(() async {
        final json = await _api.get<_Json>(
          '/api/v1/cars',
          query: {..._query(filter), 'page': page, 'page_size': pageSize},
        );
        final dto = PagedDto.fromJson(
          json,
          (e) => CarDto.fromJson(e! as _Json),
        );
        return Paged(
          items: [for (final c in dto.items) c.toDomain()],
          total: dto.total,
          page: dto.page,
          hasMore: dto.hasMore,
        );
      });

  @override
  Future<int> count(SearchFilter filter) => _parse(() async {
        final json = await _api.get<_Json>(
          '/api/v1/cars/count',
          query: _query(filter),
        );
        return json['count'] as int;
      });

  @override
  Future<Car> getById(String id) => _parse(() async {
        final json = await _api.get<_Json>(
          '/api/v1/cars/${Uri.encodeComponent(id)}',
        );
        return CarDto.fromJson(json).toDomain();
      });

  @override
  Future<List<PricePoint>> priceHistory(String id) => _parse(() async {
        final json = await _api.get<List<dynamic>>(
          '/api/v1/cars/${Uri.encodeComponent(id)}/price-history',
        );
        return json
            .map((e) => PricePointDto.fromJson(e as _Json))
            .map((p) => PricePoint(date: p.date, priceEur: p.priceEur))
            .toList();
      });

  @override
  Future<void> sendInquiry(String id, String message) => _api.post(
        '/api/v1/cars/${Uri.encodeComponent(id)}/inquiries',
        body: {'message': message},
      );

  @override
  Future<List<String>> makes() => _parse(() async {
        final json = await _api.get<List<dynamic>>('/api/v1/makes');
        return json.cast<String>();
      });

  @override
  Future<List<String>> models(Set<String> makes) => _parse(() async {
        final json = await _api.get<List<dynamic>>(
          '/api/v1/models',
          query: {'make': makes.toList()},
        );
        return json.cast<String>();
      });

  // ───────── domain → query params ─────────

  _Json _query(SearchFilter f) => {
        if (f.query.isNotEmpty) 'q': f.query,
        if (f.makes.isNotEmpty) 'make': f.makes.toList(),
        if (f.models.isNotEmpty) 'model': f.models.toList(),
        if (f.priceMinEur != null) 'price_min': f.priceMinEur,
        if (f.priceMaxEur != null) 'price_max': f.priceMaxEur,
        if (f.yearMin != null) 'year_min': f.yearMin,
        if (f.yearMax != null) 'year_max': f.yearMax,
        if (f.mileageMaxKm != null) 'mileage_max': f.mileageMaxKm,
        if (f.fuels.isNotEmpty) 'fuel': f.fuels.map((e) => e.name).toList(),
        if (f.transmission != null) 'transmission': f.transmission!.name,
        'sort': _sortToApi(f.sort),
      };

  static String _sortToApi(SortOrder s) => switch (s) {
        SortOrder.newest => 'newest',
        SortOrder.priceAsc => 'price_asc',
        SortOrder.priceDesc => 'price_desc',
        SortOrder.mileageAsc => 'mileage_asc',
      };

  /// Any non-[AppException] error (bad JSON shape) → [ParsingException].
  Future<T> _parse<T>(Future<T> Function() body) async {
    try {
      return await body();
    } on AppException {
      rethrow;
    } on Object catch (e) {
      throw ParsingException(e.toString());
    }
  }
}
