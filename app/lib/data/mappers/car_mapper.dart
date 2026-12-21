import 'package:app/data/models/car_dto.dart';
import 'package:app/data/models/equipment_dto.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/equipment.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/seller_type.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:app/utils/app_exception.dart';

/// API / storage DTO → domain.
extension CarDtoMapper on CarDto {
  /// Throws [ParsingException] for an unknown fuel or transmission.
  Car toDomain() => Car(
        id: id,
        make: make,
        model: model,
        variant: variant,
        priceEur: priceEur,
        previousPriceEur: previousPriceEur,
        firstRegistrationYear: firstRegistrationYear,
        mileageKm: mileageKm,
        fuel: _fuelFromApi(fuel),
        transmission: _transmissionFromApi(transmission),
        powerPs: powerPs,
        color: color,
        consumptionL100km: consumptionL100km,
        city: city,
        distanceKm: distanceKm,
        imageUrls: imageUrls,
        description: description,
        isSold: isSold,
        listedAt: listedAt,
        sellerType:
            sellerType == 'private' ? SellerType.private : SellerType.dealer,
        sellerPhone: sellerPhone,
        equipment: [
          for (final e in equipment)
            Equipment(
              id: e.id,
              // A category the app does not know yet goes to «Weiteres».
              category: EquipmentCategory.values.asNameMap()[e.category] ??
                  EquipmentCategory.other,
              group: e.group,
              name: e.name,
            ),
        ],
      );

  static Fuel _fuelFromApi(String v) => switch (v) {
        'petrol' => Fuel.petrol,
        'diesel' => Fuel.diesel,
        'electric' => Fuel.electric,
        'hybrid' => Fuel.hybrid,
        _ => throw ParsingException('Unknown fuel: $v'),
      };

  static Transmission _transmissionFromApi(String v) => switch (v) {
        'manual' => Transmission.manual,
        'automatic' => Transmission.automatic,
        _ => throw ParsingException('Unknown transmission: $v'),
      };
}

/// Domain → DTO, for local snapshots (compare list).
extension CarToDto on Car {
  CarDto toDto() => CarDto(
        id: id,
        make: make,
        model: model,
        variant: variant,
        priceEur: priceEur,
        previousPriceEur: previousPriceEur,
        firstRegistrationYear: firstRegistrationYear,
        mileageKm: mileageKm,
        fuel: fuel.name,
        transmission: transmission.name,
        powerPs: powerPs,
        color: color,
        consumptionL100km: consumptionL100km,
        city: city,
        distanceKm: distanceKm,
        imageUrls: imageUrls,
        description: description,
        isSold: isSold,
        listedAt: listedAt,
        sellerType: sellerType.name,
        sellerPhone: sellerPhone,
        equipment: [
          for (final e in equipment)
            EquipmentDto(
              id: e.id,
              category: e.category.name,
              group: e.group,
              name: e.name,
            ),
        ],
      );
}
