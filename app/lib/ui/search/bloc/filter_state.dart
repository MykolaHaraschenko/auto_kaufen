part of 'filter_cubit.dart';

final class FilterState extends Equatable {
  const FilterState({
    required this.draft,
    this.count,
    this.isCounting = false,
    this.countFailed = false,
  });

  /// Filter being edited in the sheet. Applied only on «… anzeigen».
  final SearchFilter draft;

  /// Last known number of matches, `null` until the first answer.
  final int? count;
  final bool isCounting;
  final bool countFailed;

  FilterState copyWith({
    SearchFilter? draft,
    int? count,
    bool? isCounting,
    bool? countFailed,
  }) =>
      FilterState(
        draft: draft ?? this.draft,
        count: count ?? this.count,
        isCounting: isCounting ?? this.isCounting,
        countFailed: countFailed ?? this.countFailed,
      );

  @override
  List<Object?> get props => [draft, count, isCounting, countFailed];
}
