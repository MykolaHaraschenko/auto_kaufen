import 'package:app/data/models/car_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'promotion_dto.freezed.dart';
part 'promotion_dto.g.dart';

/// Promotion exactly as the API sends it.
@freezed
abstract class PromotionDto with _$PromotionDto {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory PromotionDto({
    required String id,
    required String title,
    required String headline,
    @Default('') String subtitle,
    @Default('') String badge,
    @Default('') String circleBadge,
    @Default('') String icon,
    @Default('') String accent, // "red" | "green" | "neutral"
    @Default('') String carLabel,
    @Default(<PromotionBenefitDto>[]) List<PromotionBenefitDto> benefits,
    CarDto? car,
  }) = _PromotionDto;

  factory PromotionDto.fromJson(Map<String, dynamic> json) =>
      _$PromotionDtoFromJson(json);
}

@freezed
abstract class PromotionBenefitDto with _$PromotionBenefitDto {
  const factory PromotionBenefitDto({
    required String text,
    @Default('') String icon,
    @Default(false) bool highlight,
  }) = _PromotionBenefitDto;

  factory PromotionBenefitDto.fromJson(Map<String, dynamic> json) =>
      _$PromotionBenefitDtoFromJson(json);
}
