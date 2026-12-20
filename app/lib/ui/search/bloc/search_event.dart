part of 'search_bloc.dart';

sealed class SearchEvent {
  const SearchEvent();
}

/// First load and pull-to-refresh.
final class SearchRequested extends SearchEvent {
  const SearchRequested();
}

/// User typed in the search bar.
final class SearchQueryChanged extends SearchEvent {
  const SearchQueryChanged(this.query);
  final String query;
}

/// List scrolled near the end.
final class SearchNextPageRequested extends SearchEvent {
  const SearchNextPageRequested();
}

final class SearchFilterChanged extends SearchEvent {
  const SearchFilterChanged(this.filter);
  final SearchFilter filter;
}

final class SearchSortChanged extends SearchEvent {
  const SearchSortChanged(this.sort);
  final SortOrder sort;
}
