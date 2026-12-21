import 'package:app/data/models/equipment_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'car_dto.freezed.dart';
part 'car_dto.g.dart';

/// Car exactly as the API sends it.
@freezed
abstract class CarDto with _$CarDto {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory CarDto({
    required String id,
    required String make,
    required String model,
    required int priceEur,
    required int firstRegistrationYear,
    required int mileageKm,
    required String fuel, // "petrol" | "diesel" | "electric" | "hybrid"
    required String transmission, // "manual" | "automatic"
    required int powerPs,
    required DateTime listedAt,
    @Default('') String variant,
    @Default('') String color,
    @Default('') String city,
    @Default('') String description,
    @Default(<String>[]) List<String> imageUrls,
    @Default(false) bool isSold,
    @Default('dealer') String sellerType, // "private" | "dealer"
    @Default('') String sellerPhone,
    @Default(<EquipmentDto>[]) List<EquipmentDto> equipment,
    int? previousPriceEur,
    @JsonKey(name: 'consumption_l100km') double? consumptionL100km,
    int? distanceKm,
  }) = _CarDto;

  factory CarDto.fromJson(Map<String, dynamic> json) => _$CarDtoFromJson(json);
}
