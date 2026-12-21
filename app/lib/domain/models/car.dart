import 'package:app/domain/models/equipment.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/seller_type.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'car.freezed.dart';

/// A used car listing.
@freezed
abstract class Car with _$Car {
  const factory Car({
    required String id,
    required String make,          // «VW»
    required String model,         // «Golf»
    required String variant,       // «1.5 TSI», може бути ''
    required int priceEur,
    required int firstRegistrationYear,
    required int mileageKm,
    required Fuel fuel,
    required Transmission transmission,
    required int powerPs,
    required String color,
    required String city,
    required List<String> imageUrls,
    required String description,
    required bool isSold,
    required DateTime listedAt,
    @Default(SellerType.dealer) SellerType sellerType,
    @Default('') String sellerPhone, // '' → no phone number
    /// Only the details request fills this; empty in search results.
    @Default(<Equipment>[]) List<Equipment> equipment,
    int? previousPriceEur,         // ціна 7 днів тому; null → не змінювалась
    double? consumptionL100km,     // null для електро
    int? distanceKm,               // null, якщо локація невідома
  }) = _Car;

  const Car._(); // (1)

  /// «VW Golf 1.5 TSI» – without a trailing space when variant is empty.
  String get title =>
      [make, model, variant].where((part) => part.isNotEmpty).join(' '); // (2)

  /// How much the price dropped, or `null` if it didn't drop.
  int? get priceDropEur => switch (previousPriceEur) { // (3)
        final prev? when prev > priceEur => prev - priceEur,
        _ => null,
      };

  /// First photo for list cards, or `null` if there are no photos.
  String? get coverImageUrl => imageUrls.isEmpty ? null : imageUrls.first;
}
