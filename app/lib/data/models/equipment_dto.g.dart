// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'equipment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EquipmentDto _$EquipmentDtoFromJson(Map<String, dynamic> json) =>
    _EquipmentDto(
      id: json['id'] as String,
      category: json['category'] as String,
      name: json['name'] as String,
      group: json['group'] as String? ?? '',
    );

Map<String, dynamic> _$EquipmentDtoToJson(_EquipmentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category,
      'name': instance.name,
      'group': instance.group,
    };
