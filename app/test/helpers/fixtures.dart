import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/equipment.dart';
import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/transmission.dart';

/// Test car with sensible defaults; override what the test cares about.
Car testCar({
  String id = '1',
  String make = 'VW',
  String model = 'Golf',
  String variant = '1.5 TSI',
  int priceEur = 18990,
  int? previousPriceEur,
  int year = 2019,
  int mileageKm = 85000,
  Fuel fuel = Fuel.petrol,
  Transmission transmission = Transmission.automatic,
  int powerPs = 130,
  double? consumption = 5.4,
  bool isSold = false,
  List<Equipment> equipment = const [],
}) =>
    Car(
      id: id,
      make: make,
      model: model,
      variant: variant,
      priceEur: priceEur,
      previousPriceEur: previousPriceEur,
      firstRegistrationYear: year,
      mileageKm: mileageKm,
      fuel: fuel,
      transmission: transmission,
      powerPs: powerPs,
      color: 'Reflexsilber',
      city: 'München',
      distanceKm: 12,
      imageUrls: const [],
      description: 'Scheckheftgepflegt.',
      isSold: isSold,
      listedAt: DateTime(2026, 12),
      consumptionL100km: consumption,
      sellerPhone: '+498999998123',
      equipment: equipment,
    );
