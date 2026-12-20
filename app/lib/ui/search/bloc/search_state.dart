part of 'search_bloc.dart';

enum SearchStatus { initial, loading, success, failure }

final class SearchState extends Equatable {
  const SearchState({
    this.status = SearchStatus.initial,
    this.filter = const SearchFilter(),
    this.cars = const [],
    this.total = 0,
    this.page = 0,
    this.hasMore = true,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
  });

  final SearchStatus status; // стан першої сторінки
  final SearchFilter filter;
  final List<Car> cars;
  final int total; // «128 Fahrzeuge»
  final int page;
  final bool hasMore;
  final bool isLoadingMore; // індикатор внизу
  final bool loadMoreFailed; // «Laden fehlgeschlagen · Erneut versuchen»

  SearchState copyWith({
    SearchStatus? status,
    SearchFilter? filter,
    List<Car>? cars,
    int? total,
    int? page,
    bool? hasMore,
    bool? isLoadingMore,
    bool? loadMoreFailed,
  }) =>
      SearchState(
        status: status ?? this.status,
        filter: filter ?? this.filter,
        cars: cars ?? this.cars,
        total: total ?? this.total,
        page: page ?? this.page,
        hasMore: hasMore ?? this.hasMore,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        loadMoreFailed: loadMoreFailed ?? this.loadMoreFailed,
      );

  @override
  List<Object?> get props => [
        status,
        filter,
        cars,
        total,
        page,
        hasMore,
        isLoadingMore,
        loadMoreFailed,
      ];
}
