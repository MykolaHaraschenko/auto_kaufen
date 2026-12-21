import 'package:freezed_annotation/freezed_annotation.dart';

part 'equipment_dto.freezed.dart';
part 'equipment_dto.g.dart';

@freezed
abstract class EquipmentDto with _$EquipmentDto {
  const factory EquipmentDto({
    required String id,
    required String category,
    required String name,
    @Default('') String group,
  }) = _EquipmentDto;

  factory EquipmentDto.fromJson(Map<String, dynamic> json) =>
      _$EquipmentDtoFromJson(json);
}
