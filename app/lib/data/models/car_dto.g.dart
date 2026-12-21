// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CarDto _$CarDtoFromJson(Map<String, dynamic> json) => _CarDto(
  id: json['id'] as String,
  make: json['make'] as String,
  model: json['model'] as String,
  priceEur: (json['price_eur'] as num).toInt(),
  firstRegistrationYear: (json['first_registration_year'] as num).toInt(),
  mileageKm: (json['mileage_km'] as num).toInt(),
  fuel: json['fuel'] as String,
  transmission: json['transmission'] as String,
  powerPs: (json['power_ps'] as num).toInt(),
  listedAt: DateTime.parse(json['listed_at'] as String),
  variant: json['variant'] as String? ?? '',
  color: json['color'] as String? ?? '',
  city: json['city'] as String? ?? '',
  description: json['description'] as String? ?? '',
  imageUrls:
      (json['image_urls'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  isSold: json['is_sold'] as bool? ?? false,
  sellerType: json['seller_type'] as String? ?? 'dealer',
  sellerPhone: json['seller_phone'] as String? ?? '',
  equipment:
      (json['equipment'] as List<dynamic>?)
          ?.map((e) => EquipmentDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <EquipmentDto>[],
  previousPriceEur: (json['previous_price_eur'] as num?)?.toInt(),
  consumptionL100km: (json['consumption_l100km'] as num?)?.toDouble(),
  distanceKm: (json['distance_km'] as num?)?.toInt(),
);

Map<String, dynamic> _$CarDtoToJson(_CarDto instance) => <String, dynamic>{
  'id': instance.id,
  'make': instance.make,
  'model': instance.model,
  'price_eur': instance.priceEur,
  'first_registration_year': instance.firstRegistrationYear,
  'mileage_km': instance.mileageKm,
  'fuel': instance.fuel,
  'transmission': instance.transmission,
  'power_ps': instance.powerPs,
  'listed_at': instance.listedAt.toIso8601String(),
  'variant': instance.variant,
  'color': instance.color,
  'city': instance.city,
  'description': instance.description,
  'image_urls': instance.imageUrls,
  'is_sold': instance.isSold,
  'seller_type': instance.sellerType,
  'seller_phone': instance.sellerPhone,
  'equipment': instance.equipment.map((e) => e.toJson()).toList(),
  'previous_price_eur': instance.previousPriceEur,
  'consumption_l100km': instance.consumptionL100km,
  'distance_km': instance.distanceKm,
};
