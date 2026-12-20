import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged.freezed.dart';

/// One page of a paginated list.
@freezed
abstract class Paged<T> with _$Paged<T> {
  const factory Paged({
    required List<T> items,
    required int total,   // всього знайдено → «128 Fahrzeuge»
    required int page,    // з 1
    required bool hasMore, // чи є наступна сторінка
  }) = _Paged<T>;
}
