import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged_dto.freezed.dart';
part 'paged_dto.g.dart';

/// Paginated response: `{ items, total, page, has_more }`.
@Freezed(genericArgumentFactories: true)
abstract class PagedDto<T> with _$PagedDto<T> {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    genericArgumentFactories: true,
  )
  const factory PagedDto({
    required List<T> items,
    required int total,
    required int page,
    required bool hasMore,
  }) = _PagedDto<T>;

  factory PagedDto.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$PagedDtoFromJson(json, fromJsonT);
}
