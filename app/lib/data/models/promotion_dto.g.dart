// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promotion_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PromotionDto _$PromotionDtoFromJson(Map<String, dynamic> json) =>
    _PromotionDto(
      id: json['id'] as String,
      title: json['title'] as String,
      headline: json['headline'] as String,
      subtitle: json['subtitle'] as String? ?? '',
      badge: json['badge'] as String? ?? '',
      circleBadge: json['circle_badge'] as String? ?? '',
      icon: json['icon'] as String? ?? '',
      accent: json['accent'] as String? ?? '',
      carLabel: json['car_label'] as String? ?? '',
      benefits:
          (json['benefits'] as List<dynamic>?)
              ?.map(
                (e) => PromotionBenefitDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <PromotionBenefitDto>[],
      car: json['car'] == null
          ? null
          : CarDto.fromJson(json['car'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PromotionDtoToJson(_PromotionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'headline': instance.headline,
      'subtitle': instance.subtitle,
      'badge': instance.badge,
      'circle_badge': instance.circleBadge,
      'icon': instance.icon,
      'accent': instance.accent,
      'car_label': instance.carLabel,
      'benefits': instance.benefits.map((e) => e.toJson()).toList(),
      'car': instance.car?.toJson(),
    };

_PromotionBenefitDto _$PromotionBenefitDtoFromJson(Map<String, dynamic> json) =>
    _PromotionBenefitDto(
      text: json['text'] as String,
      icon: json['icon'] as String? ?? '',
      highlight: json['highlight'] as bool? ?? false,
    );

Map<String, dynamic> _$PromotionBenefitDtoToJson(
  _PromotionBenefitDto instance,
) => <String, dynamic>{
  'text': instance.text,
  'icon': instance.icon,
  'highlight': instance.highlight,
};
