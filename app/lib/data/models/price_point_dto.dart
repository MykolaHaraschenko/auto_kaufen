import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_point_dto.freezed.dart';
part 'price_point_dto.g.dart';

/// One point of price history as the API sends it.
@freezed
abstract class PricePointDto with _$PricePointDto {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory PricePointDto({
    required DateTime date,
    required int priceEur,
  }) = _PricePointDto;

  factory PricePointDto.fromJson(Map<String, dynamic> json) =>
      _$PricePointDtoFromJson(json);
}
