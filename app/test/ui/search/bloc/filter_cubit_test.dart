import 'dart:async';

import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/sort_order.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/ui/search/bloc/filter_cubit.dart';
import 'package:app/utils/app_exception.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements CarRepository;

void main() {
  late _MockRepo repo;
  setUpAll(() => registerFallbackValue(const SearchFilter()));
  setUp(() {
    repo = _MockRepo();
    when(() => repo.count(any())).thenAnswer((_) async => 42);
  });

  blocTest<FilterCubit, FilterState>(
    'counts the initial filter right away',
    build: () => FilterCubit(repo, const SearchFilter()),
    expect: () => [const FilterState(draft: SearchFilter(), count: 42)],
  );

  blocTest<FilterCubit, FilterState>(
    'fast changes end in one count request for the last filter',
    build: () => FilterCubit(repo, const SearchFilter()),
    act: (cubit) => cubit
      ..priceChanged(null, 20000)
      ..priceChanged(null, 15000),
    wait: const Duration(milliseconds: 400),
    verify: (cubit) {
      verifyNever(() => repo.count(const SearchFilter(priceMaxEur: 20000)));
      verify(() => repo.count(const SearchFilter(priceMaxEur: 15000)))
          .called(1);
      expect(cubit.state.count, 42);
      expect(cubit.state.isCounting, isFalse);
    },
  );

  test('a late answer for an old filter is ignored', () async {
    final slow = Completer<int>();
    when(() => repo.count(const SearchFilter()))
        .thenAnswer((_) => slow.future);
    when(() => repo.count(const SearchFilter(fuels: {Fuel.diesel})))
        .thenAnswer((_) async => 7);

    final cubit = FilterCubit(
      repo,
      const SearchFilter(),
      debounce: Duration.zero,
    )..fuelToggled(Fuel.diesel);
    await Future<void>.delayed(const Duration(milliseconds: 10));
    slow.complete(99); // answer for the initial filter arrives last
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state.count, 7);
    expect(cubit.state.isCounting, isFalse);
    await cubit.close();
  });

  blocTest<FilterCubit, FilterState>(
    'count error keeps the last count and sets countFailed',
    build: () {
      // Async throw: a sync one would emit inside the constructor,
      // before blocTest starts listening.
      when(
        () => repo.count(any()),
      ).thenAnswer((_) async => throw const NetworkException());
      return FilterCubit(repo, const SearchFilter());
    },
    expect: () => [
      const FilterState(draft: SearchFilter(), countFailed: true),
    ],
  );

  blocTest<FilterCubit, FilterState>(
    'reset clears the sheet but keeps query and sort',
    build: () => FilterCubit(
      repo,
      const SearchFilter(
        query: 'golf',
        sort: SortOrder.priceAsc,
        priceMaxEur: 15000,
        fuels: {Fuel.diesel},
      ),
    ),
    act: (cubit) => cubit.reset(),
    verify: (cubit) => expect(
      cubit.state.draft,
      const SearchFilter(query: 'golf', sort: SortOrder.priceAsc),
    ),
  );

  blocTest<FilterCubit, FilterState>(
    'clearing the makes clears the models too',
    build: () => FilterCubit(
      repo,
      const SearchFilter(makes: {'VW'}, models: {'Golf'}),
    ),
    act: (cubit) => cubit
      ..makesChanged({'VW', 'BMW'})
      ..makesChanged({}),
    verify: (cubit) {
      expect(cubit.state.draft.makes, isEmpty);
      expect(cubit.state.draft.models, isEmpty);
    },
  );

  blocTest<FilterCubit, FilterState>(
    'adding a make keeps the chosen models',
    build: () => FilterCubit(
      repo,
      const SearchFilter(makes: {'VW'}, models: {'Golf'}),
    ),
    act: (cubit) => cubit
      ..makesChanged({'VW', 'BMW'})
      ..modelsChanged({'Golf', '320d'}),
    verify: (cubit) => expect(
      cubit.state.draft,
      const SearchFilter(makes: {'VW', 'BMW'}, models: {'Golf', '320d'}),
    ),
  );
}
