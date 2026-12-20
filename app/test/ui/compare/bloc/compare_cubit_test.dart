import 'package:app/domain/models/car.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/domain/repositories/compare_store.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/utils/app_exception.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/fixtures.dart';

class _MockRepo extends Mock implements CarRepository;

class _MockStore extends Mock implements CompareStore;

void main() {
  late _MockRepo repo;
  late _MockStore store;

  final a = testCar();
  final b = testCar(id: '2', priceEur: 15000);

  setUpAll(() => registerFallbackValue(<Car>[]));

  setUp(() {
    repo = _MockRepo();
    store = _MockStore();
    when(() => store.write(any())).thenAnswer((_) async {});
  });

  blocTest<CompareCubit, CompareState>(
    'load shows saved cars, then refreshes them from the API',
    build: () {
      when(() => store.read()).thenAnswer((_) async => [a, b]);
      when(() => repo.getById('1'))
          .thenAnswer((_) async => a.copyWith(priceEur: 17990));
      when(() => repo.getById('2'))
          .thenAnswer((_) async => throw const NetworkException());
      return CompareCubit(repo, store);
    },
    act: (c) => c.load(),
    expect: () => [
      const CompareState(),
      CompareState(status: CompareStatus.ready, cars: [a, b]),
      CompareState(
        status: CompareStatus.ready,
        cars: [a.copyWith(priceEur: 17990), b], // offline car keeps snapshot
      ),
    ],
  );

  blocTest<CompareCubit, CompareState>(
    'store read error → failure',
    build: () {
      when(() => store.read()).thenThrow(Exception('disk'));
      return CompareCubit(repo, store);
    },
    act: (c) => c.load(),
    expect: () => [
      const CompareState(),
      const CompareState(status: CompareStatus.failure),
    ],
  );

  test('add returns added with count, already added and limit', () {
    final cubit = CompareCubit(repo, store);
    expect(cubit.add(a), const CompareAdded(1));
    expect(cubit.add(a), const CompareAlreadyAdded());
    expect(cubit.add(b), const CompareAdded(2));
    expect(cubit.add(testCar(id: '3')), const CompareAdded(3));
    expect(cubit.add(testCar(id: '4')), const CompareAdded(4));
    expect(cubit.add(testCar(id: '5')), const CompareLimitReached());
    expect(cubit.state.count, CompareCubit.maxCars);
    verify(() => store.write(any())).called(4);
  });

  test('remove returns the car and saves', () {
    final cubit = CompareCubit(repo, store)..add(a);
    expect(cubit.remove('1'), a);
    expect(cubit.remove('1'), isNull);
    expect(cubit.state.cars, isEmpty);
  });

  blocTest<CompareCubit, CompareState>(
    'onlyDifferencesChanged toggles the switch',
    build: () => CompareCubit(repo, store),
    act: (c) => c.onlyDifferencesChanged(value: true),
    expect: () => [const CompareState(onlyDifferences: true)],
  );
}
