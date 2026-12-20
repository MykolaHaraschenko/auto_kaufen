import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/sort_order.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_filter.freezed.dart';

/// What the user is searching for. `null` in a range means "no limit".
@freezed
abstract class SearchFilter with _$SearchFilter {
  const factory SearchFilter({
    @Default('') String query,
    @Default(<String>{}) Set<String> makes,
    @Default(<String>{}) Set<String> models,
    @Default(<Fuel>{}) Set<Fuel> fuels,
    @Default(SortOrder.newest) SortOrder sort,
    int? priceMinEur,
    int? priceMaxEur,
    int? yearMin,
    int? yearMax,
    int? mileageMaxKm,
    Transmission? transmission, // null = «Alle»
  }) = _SearchFilter;

  const SearchFilter._();

  /// Number of active filter groups – shown as «Filter · 3».
  /// Query and sort are not counted: they are not in the filter sheet.
  int get activeCount => [
        makes.isNotEmpty || models.isNotEmpty,
        priceMinEur != null || priceMaxEur != null,
        yearMin != null || yearMax != null,
        mileageMaxKm != null,
        fuels.isNotEmpty,
        transmission != null,
      ].where((isActive) => isActive).length; // (1)

  /// True when nothing narrows the search.
  bool get isEmpty => activeCount == 0 && query.isEmpty;
}
