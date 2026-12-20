import 'dart:async';

import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/paged.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/sort_order.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/ui/search/bloc/search_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements CarRepository;

const _empty = Paged<Car>(items: [], total: 0, page: 1, hasMore: false);

void main() {
  late _MockRepo repo;
  setUpAll(() => registerFallbackValue(const SearchFilter()));
  setUp(() => repo = _MockRepo());

  void stubSearch(Future<Paged<Car>> Function() answer, {SearchFilter? f}) =>
      when(
        () => repo.search(
          f ?? any(),
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
        ),
      ).thenAnswer((_) => answer());

  blocTest<SearchBloc, SearchState>(
    'emits loading then success on SearchRequested',
    build: () {
      stubSearch(() async => _empty);
      return SearchBloc(repo);
    },
    act: (bloc) => bloc.add(const SearchRequested()),
    expect: () => [
      isA<SearchState>()
          .having((s) => s.status, 'status', SearchStatus.loading),
      isA<SearchState>()
          .having((s) => s.status, 'status', SearchStatus.success),
    ],
  );

  final slowPage2 = Completer<Paged<Car>>();
  blocTest<SearchBloc, SearchState>(
    'refresh during slow next page does not leave isLoadingMore stuck',
    build: () {
      stubSearch(
        () async => const Paged(items: [], total: 40, page: 1, hasMore: true),
      );
      when(
        () => repo.search(
          any(),
          page: 2,
          pageSize: any(named: 'pageSize'),
        ),
      ).thenAnswer((_) => slowPage2.future);
      return SearchBloc(repo);
    },
    act: (bloc) async {
      bloc.add(const SearchRequested());
      await bloc.stream.firstWhere((s) => s.status == SearchStatus.success);
      bloc.add(const SearchNextPageRequested());
      await bloc.stream.firstWhere((s) => s.isLoadingMore);
      bloc.add(const SearchRequested());
      await bloc.stream.firstWhere(
        (s) => s.status == SearchStatus.success && !s.isLoadingMore,
      );
      slowPage2.complete(
        const Paged(items: [], total: 40, page: 2, hasMore: true),
      );
      await slowPage2.future;
    },
    verify: (bloc) => expect(bloc.state.isLoadingMore, isFalse),
  );

  blocTest<SearchBloc, SearchState>(
    'SearchFilterChanged keeps query and sort and loads again',
    build: () {
      stubSearch(() async => _empty);
      return SearchBloc(repo);
    },
    seed: () => const SearchState(
      status: SearchStatus.success,
      filter: SearchFilter(query: 'golf', sort: SortOrder.priceAsc),
    ),
    act: (bloc) =>
        bloc.add(const SearchFilterChanged(SearchFilter(priceMaxEur: 15000))),
    verify: (bloc) {
      const expected = SearchFilter(
        query: 'golf',
        sort: SortOrder.priceAsc,
        priceMaxEur: 15000,
      );
      expect(bloc.state.filter, expected);
      verify(
        () => repo.search(
          expected,
          page: any(named: 'page'),
          pageSize: any(named: 'pageSize'),
        ),
      ).called(1);
    },
  );

  blocTest<SearchBloc, SearchState>(
    'SearchSortChanged with the same sort does nothing',
    build: () => SearchBloc(repo),
    act: (bloc) => bloc.add(const SearchSortChanged(SortOrder.newest)),
    expect: () => <SearchState>[],
  );

  test('result of an older filter is dropped', () async {
    const diesel = SearchFilter(fuels: {Fuel.diesel});
    final slowDiesel = Completer<Paged<Car>>();
    stubSearch(
      () async => const Paged(items: [], total: 3, page: 1, hasMore: false),
    );
    stubSearch(() => slowDiesel.future, f: diesel); // last stub wins

    final bloc = SearchBloc(repo)..add(const SearchFilterChanged(diesel));
    await bloc.stream.firstWhere((s) => s.status == SearchStatus.loading);
    // Sort has its own handler, so restartable() does not cancel
    // the diesel request: only the filter check in the bloc saves us.
    bloc.add(const SearchSortChanged(SortOrder.priceAsc));
    await bloc.stream.firstWhere((s) => s.status == SearchStatus.success);
    slowDiesel.complete(
      const Paged(items: [], total: 99, page: 1, hasMore: false),
    );
    await Future<void>.delayed(Duration.zero);

    expect(bloc.state.total, 3);
    await bloc.close();
  });
}
