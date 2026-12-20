import 'package:app/domain/models/price_change.dart';
import 'package:app/domain/models/price_point.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/ui/car_details/bloc/car_details_cubit.dart';
import 'package:app/utils/app_exception.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/fixtures.dart';

class _MockRepo extends Mock implements CarRepository;

void main() {
  late _MockRepo repo;
  final car = testCar();
  final now = DateTime(2026, 12, 20);

  setUp(() => repo = _MockRepo());

  CarDetailsCubit build() => CarDetailsCubit(repo, '1', now: () => now);

  blocTest<CarDetailsCubit, CarDetailsState>(
    'loads car + history and computes the 30-day change',
    build: () {
      when(() => repo.getById('1')).thenAnswer((_) async => car);
      when(() => repo.priceHistory('1')).thenAnswer(
        (_) async => [
          PricePoint(date: DateTime(2026, 8), priceEur: 30000), // > 90 days
          PricePoint(date: DateTime(2026, 11, 15), priceEur: 20190),
          PricePoint(date: DateTime(2026, 12, 12), priceEur: 18990),
        ],
      );
      return build();
    },
    act: (c) => c.load(),
    expect: () => [
      const CarDetailsLoading(),
      CarDetailsLoaded(
        car: car,
        priceHistory: [
          PricePoint(date: DateTime(2026, 11, 15), priceEur: 20190),
          PricePoint(date: DateTime(2026, 12, 12), priceEur: 18990),
        ],
        priceChange: PriceChange(
          deltaEur: -1200,
          since: DateTime(2026, 12, 12),
        ),
      ),
    ],
  );

  blocTest<CarDetailsCubit, CarDetailsState>(
    'history failure still shows the car without chart',
    build: () {
      when(() => repo.getById('1')).thenAnswer((_) async => car);
      when(() => repo.priceHistory('1'))
          .thenAnswer((_) async => throw const ServerException(500));
      return build();
    },
    act: (c) => c.load(),
    expect: () => [
      const CarDetailsLoading(),
      CarDetailsLoaded(
        car: car,
        priceHistory: const [],
        priceChange: PriceChange.unchanged,
      ),
    ],
  );

  blocTest<CarDetailsCubit, CarDetailsState>(
    '404 → NotFound',
    build: () {
      when(() => repo.getById('1'))
          .thenAnswer((_) async => throw const NotFoundException());
      when(() => repo.priceHistory('1'))
          .thenAnswer((_) async => throw const NotFoundException());
      return build();
    },
    act: (c) => c.load(),
    expect: () => [const CarDetailsLoading(), const CarDetailsNotFound()],
  );

  blocTest<CarDetailsCubit, CarDetailsState>(
    'network error → Failure, retry recovers',
    build: () {
      var calls = 0;
      when(() => repo.getById('1')).thenAnswer((_) async {
        if (calls++ == 0) throw const NetworkException();
        return car;
      });
      when(() => repo.priceHistory('1')).thenAnswer((_) async => const []);
      return build();
    },
    act: (c) async {
      await c.load();
      await c.load();
    },
    expect: () => [
      const CarDetailsLoading(),
      isA<CarDetailsFailure>(),
      const CarDetailsLoading(),
      isA<CarDetailsLoaded>(),
    ],
  );
}
