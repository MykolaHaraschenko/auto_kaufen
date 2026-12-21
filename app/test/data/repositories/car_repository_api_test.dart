import 'dart:convert';
import 'dart:typed_data';

import 'package:app/data/repositories/car_repository_api.dart';
import 'package:app/data/repositories/promotion_repository_api.dart';
import 'package:app/data/services/api_client.dart';
import 'package:app/domain/models/equipment.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/promotion.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/seller_type.dart';
import 'package:app/domain/models/sort_order.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:app/utils/app_exception.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers requests with canned bodies and records the URLs.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.routes);

  final Map<String, (int, String)> routes;
  final requests = <Uri>[];
  final bodies = <Object?>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options.uri);
    bodies.add(options.data);
    final (status, body) = routes[options.uri.path] ?? (404, '{}');
    return ResponseBody.fromString(
      body,
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json; charset=utf-8'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Same JSON as the Go handler writes (see backend handler_test.go).
const _carJson = '''
{"id":"c0001","make":"VW","model":"Golf","variant":"1.5 TSI","price_eur":18990,
"previous_price_eur":19990,"first_registration_year":2019,"mileage_km":85000,
"fuel":"petrol","transmission":"automatic","power_ps":130,"color":"Schwarz",
"city":"80331 München","image_urls":["https://picsum.photos/seed/a/800/600"],
"description":"Scheckheftgepflegt.","is_sold":false,
"listed_at":"2026-12-01T10:00:00Z","consumption_l100km":5.4,"distance_km":null,
"seller_type":"private","seller_phone":"+498999998123","equipment":[
{"id":"tempomat","category":"comfort","group":"Fahren & Parken","name":"Tempomat"},
{"id":"5-sitzer","category":"other","group":"","name":"5-Sitzer"}]}''';

const _promotionsJson = '''
[{"id":"deals","title":"Deals des Tages","subtitle":"Bis 31.12.","badge":"Top-Aktion",
"headline":"Starke Vorteile","circle_badge":"Top","icon":"percent","accent":"green",
"car_label":"Deal","benefits":[{"icon":"sell","text":"Rabatt","highlight":true}],
"car":$_carJson},
{"id":"leer","title":"Leer","subtitle":"","badge":"","headline":"Ohne Auto",
"circle_badge":"","icon":"","accent":"red","car_label":"","benefits":[],"car":null}]''';

const _evJson = '''
{"id":"c0004","make":"VW","model":"ID.3","variant":"Pro","price_eur":24990,
"previous_price_eur":null,"first_registration_year":2021,"mileage_km":30000,
"fuel":"electric","transmission":"automatic","power_ps":204,"color":"",
"city":"","image_urls":[],"description":"","is_sold":true,
"listed_at":"2026-11-20T08:00:00Z","consumption_l100km":null,"distance_km":12}''';

void main() {
  late _FakeAdapter adapter;
  late CarRepositoryApi repo;
  late PromotionRepositoryApi promotions;

  setUp(() {
    adapter = _FakeAdapter({
      '/api/v1/cars': (
        200,
        '{"items":[$_carJson,$_evJson],"total":57,"page":1,"has_more":true}',
      ),
      '/api/v1/cars/count': (200, '{"count":57}'),
      '/api/v1/cars/c0001': (200, _carJson),
      '/api/v1/cars/c0001/price-history': (
        200,
        '[{"date":"2026-11-01","price_eur":20190},'
            '{"date":"2026-11-02","price_eur":18990}]',
      ),
      '/api/v1/cars/c0001/inquiries': (204, ''),
      '/api/v1/promotions': (200, _promotionsJson),
      '/api/v1/makes': (200, '["Audi","VW"]'),
      '/api/v1/models': (200, '["Golf","Polo"]'),
    });
    final dio = Dio(
      BaseOptions(
        baseUrl: 'http://api.test',
        listFormat: ListFormat.multi,
      ),
    )..httpClientAdapter = adapter;
    final api = ApiClient(baseUrl: 'http://api.test', dio: dio);
    repo = CarRepositoryApi(api);
    promotions = PromotionRepositoryApi(api);
  });

  test('search sends Go query names and parses the page', () async {
    final page = await repo.search(
      const SearchFilter(
        query: 'golf',
        makes: {'VW', 'BMW'},
        fuels: {Fuel.petrol},
        transmission: Transmission.automatic,
        priceMaxEur: 20000,
        sort: SortOrder.priceAsc,
      ),
      page: 2,
    );

    final uri = adapter.requests.single;
    expect(uri.queryParametersAll['make'], ['VW', 'BMW']); // repeated
    expect(uri.queryParameters['q'], 'golf');
    expect(uri.queryParameters['fuel'], 'petrol');
    expect(uri.queryParameters['transmission'], 'automatic');
    expect(uri.queryParameters['price_max'], '20000');
    expect(uri.queryParameters['sort'], 'price_asc');
    expect(uri.queryParameters['page'], '2');
    expect(uri.queryParameters['page_size'], '20');

    expect(page.total, 57);
    expect(page.hasMore, isTrue);
    final golf = page.items.first;
    expect(golf.priceDropEur, 1000);
    expect(golf.consumptionL100km, 5.4);
    expect(golf.listedAt, DateTime.utc(2026, 12, 1, 10));
    final ev = page.items.last;
    expect(ev.fuel, Fuel.electric);
    expect(ev.consumptionL100km, isNull);
    expect(ev.isSold, isTrue);
  });

  test('count, details, history, makes, models', () async {
    expect(await repo.count(const SearchFilter()), 57);
    expect((await repo.getById('c0001')).title, 'VW Golf 1.5 TSI');
    final history = await repo.priceHistory('c0001');
    expect(history.map((p) => p.priceEur), [20190, 18990]);
    expect(history.first.date, DateTime(2026, 11));
    expect(await repo.makes(), ['Audi', 'VW']);
    expect(await repo.models({'VW'}), ['Golf', 'Polo']);
    expect(adapter.requests.last.queryParametersAll['make'], ['VW']);
  });

  test('details carry equipment and seller', () async {
    final car = await repo.getById('c0001');
    expect(car.sellerType, SellerType.private);
    expect(car.sellerPhone, '+498999998123');
    expect(car.equipment.map((e) => (e.category, e.group, e.name)), [
      (EquipmentCategory.comfort, 'Fahren & Parken', 'Tempomat'),
      (EquipmentCategory.other, '', '5-Sitzer'),
    ]);
  });

  test('inquiry is posted as JSON', () async {
    await repo.sendInquiry('c0001', 'Noch da?');
    expect(adapter.requests.single.path, '/api/v1/cars/c0001/inquiries');
    expect(adapter.bodies.single, {'message': 'Noch da?'});
    await expectLater(
      repo.sendInquiry('nope', 'x'),
      throwsA(isA<NotFoundException>()),
    );
  });

  test('promotions with and without a car', () async {
    final [deals, empty] = await promotions.list();
    expect(deals.accent, PromotionAccent.green);
    expect(deals.car?.title, 'VW Golf 1.5 TSI');
    expect(deals.benefits.single.highlight, isTrue);
    expect(empty.car, isNull);
  });

  test('404 → NotFoundException', () {
    expect(repo.getById('nope'), throwsA(isA<NotFoundException>()));
  });

  test('unexpected JSON → ParsingException', () {
    adapter.routes['/api/v1/cars/count'] = (200, jsonEncode({'n': 1}));
    expect(
      repo.count(const SearchFilter()),
      throwsA(isA<ParsingException>()),
    );
  });
}
