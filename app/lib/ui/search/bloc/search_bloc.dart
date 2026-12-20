import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/sort_order.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/utils/app_exception.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stream_transform/stream_transform.dart';

part 'search_event.dart';
part 'search_state.dart';

const _debounce = Duration(milliseconds: 300);

/// Debounce + cancel previous: only the last query's request matters.
EventTransformer<E> _debounceRestartable<E>() =>
    (events, mapper) =>
        restartable<E>().call(events.debounce(_debounce), mapper);

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc(this._repository) : super(const SearchState()) {
    on<SearchRequested>(_onRequested, transformer: restartable());
    on<SearchQueryChanged>(
      _onQueryChanged,
      transformer: _debounceRestartable(),
    );
    on<SearchFilterChanged>(_onFilterChanged, transformer: restartable());
    on<SearchSortChanged>(_onSortChanged, transformer: restartable());
    on<SearchNextPageRequested>(_onNextPage, transformer: droppable());
  }

  final CarRepository _repository;

  Future<void> _onRequested(SearchRequested e, Emitter<SearchState> emit) =>
      _loadFirstPage(emit);

  Future<void> _onQueryChanged(
    SearchQueryChanged e,
    Emitter<SearchState> emit,
  ) =>
      _apply(state.filter.copyWith(query: e.query.trim()), emit);

  Future<void> _onFilterChanged(
    SearchFilterChanged e,
    Emitter<SearchState> emit,
  ) =>
      _apply(
        e.filter.copyWith(
          query: state.filter.query,
          sort: state.filter.sort,
        ),
        emit,
      );

  Future<void> _onSortChanged(
    SearchSortChanged e,
    Emitter<SearchState> emit,
  ) =>
      _apply(state.filter.copyWith(sort: e.sort), emit);

  /// New filter → new result list: drop the old cars so the skeleton shows
  /// and the list starts again from the top.
  Future<void> _apply(SearchFilter filter, Emitter<SearchState> emit) async {
    if (filter == state.filter) return;
    emit(
      state.copyWith(filter: filter, cars: const [], page: 0, hasMore: true),
    );
    await _loadFirstPage(emit);
  }

  /// Keeps the current cars while loading: pull-to-refresh shows its own
  /// spinner over the list instead of the skeleton.
  Future<void> _loadFirstPage(Emitter<SearchState> emit) async {
    final filter = state.filter;
    emit(
      state.copyWith(
        status: SearchStatus.loading,
        isLoadingMore: false,
        loadMoreFailed: false,
      ),
    );

    try {
      final result = await _repository.search(filter);
      // Query, filter and sort have separate handlers, so an older request
      // can finish after a newer one. Its result is no longer wanted.
      if (state.filter != filter) return;
      emit(
        state.copyWith(
          status: SearchStatus.success,
          cars: result.items,
          total: result.total,
          page: 1,
          hasMore: result.hasMore,
        ),
      );
    } on AppException {
      if (state.filter != filter) return;
      emit(state.copyWith(status: SearchStatus.failure));
    }
  }

  Future<void> _onNextPage(
    SearchNextPageRequested e,
    Emitter<SearchState> emit,
  ) async {
    if (state.status != SearchStatus.success ||
        !state.hasMore ||
        state.isLoadingMore) {
      return;
    }

    final filter = state.filter;
    final page = state.page + 1;

    emit(state.copyWith(isLoadingMore: true, loadMoreFailed: false));

    try {
      final result = await _repository.search(filter, page: page);
      if (state.filter != filter || state.status != SearchStatus.success) {
        return;
      }
      emit(
        state.copyWith(
          cars: [...state.cars, ...result.items],
          page: page,
          hasMore: result.hasMore,
          isLoadingMore: false,
        ),
      );
    } on AppException {
      if (state.filter != filter) return;
      emit(state.copyWith(isLoadingMore: false, loadMoreFailed: true));
    }
  }
}
