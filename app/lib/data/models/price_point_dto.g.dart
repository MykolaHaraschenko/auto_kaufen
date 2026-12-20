// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_point_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PricePointDto _$PricePointDtoFromJson(Map<String, dynamic> json) =>
    _PricePointDto(
      date: DateTime.parse(json['date'] as String),
      priceEur: (json['price_eur'] as num).toInt(),
    );

Map<String, dynamic> _$PricePointDtoToJson(_PricePointDto instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'price_eur': instance.priceEur,
    };
