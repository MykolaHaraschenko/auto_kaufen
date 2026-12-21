// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'car.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Car {

 String get id; String get make; String get model; String get variant; int get priceEur; int get firstRegistrationYear; int get mileageKm; Fuel get fuel; Transmission get transmission; int get powerPs; String get color; String get city; List<String> get imageUrls; String get description; bool get isSold; DateTime get listedAt; SellerType get sellerType; String get sellerPhone;/// Only the details request fills this; empty in search results.
 List<Equipment> get equipment; int? get previousPriceEur; double? get consumptionL100km; int? get distanceKm;
/// Create a copy of Car
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarCopyWith<Car> get copyWith => _$CarCopyWithImpl<Car>(this as Car, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Car;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Car&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.make, _this.make) || other.make == _this.make)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.variant, _this.variant) || other.variant == _this.variant)&&(identical(other.priceEur, _this.priceEur) || other.priceEur == _this.priceEur)&&(identical(other.firstRegistrationYear, _this.firstRegistrationYear) || other.firstRegistrationYear == _this.firstRegistrationYear)&&(identical(other.mileageKm, _this.mileageKm) || other.mileageKm == _this.mileageKm)&&(identical(other.fuel, _this.fuel) || other.fuel == _this.fuel)&&(identical(other.transmission, _this.transmission) || other.transmission == _this.transmission)&&(identical(other.powerPs, _this.powerPs) || other.powerPs == _this.powerPs)&&(identical(other.color, _this.color) || other.color == _this.color)&&(identical(other.city, _this.city) || other.city == _this.city)&&const DeepCollectionEquality().equals(other.imageUrls, _this.imageUrls)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.isSold, _this.isSold) || other.isSold == _this.isSold)&&(identical(other.listedAt, _this.listedAt) || other.listedAt == _this.listedAt)&&(identical(other.sellerType, _this.sellerType) || other.sellerType == _this.sellerType)&&(identical(other.sellerPhone, _this.sellerPhone) || other.sellerPhone == _this.sellerPhone)&&const DeepCollectionEquality().equals(other.equipment, _this.equipment)&&(identical(other.previousPriceEur, _this.previousPriceEur) || other.previousPriceEur == _this.previousPriceEur)&&(identical(other.consumptionL100km, _this.consumptionL100km) || other.consumptionL100km == _this.consumptionL100km)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm));
}


@override
int get hashCode {
  final _this = this as Car;
  return Object.hashAll([runtimeType,_this.id,_this.make,_this.model,_this.variant,_this.priceEur,_this.firstRegistrationYear,_this.mileageKm,_this.fuel,_this.transmission,_this.powerPs,_this.color,_this.city,const DeepCollectionEquality().hash(_this.imageUrls),_this.description,_this.isSold,_this.listedAt,_this.sellerType,_this.sellerPhone,const DeepCollectionEquality().hash(_this.equipment),_this.previousPriceEur,_this.consumptionL100km,_this.distanceKm]);
}

@override
String toString() {
  final _this = this as Car;
  return 'Car(id: ${_this.id}, make: ${_this.make}, model: ${_this.model}, variant: ${_this.variant}, priceEur: ${_this.priceEur}, firstRegistrationYear: ${_this.firstRegistrationYear}, mileageKm: ${_this.mileageKm}, fuel: ${_this.fuel}, transmission: ${_this.transmission}, powerPs: ${_this.powerPs}, color: ${_this.color}, city: ${_this.city}, imageUrls: ${_this.imageUrls}, description: ${_this.description}, isSold: ${_this.isSold}, listedAt: ${_this.listedAt}, sellerType: ${_this.sellerType}, sellerPhone: ${_this.sellerPhone}, equipment: ${_this.equipment}, previousPriceEur: ${_this.previousPriceEur}, consumptionL100km: ${_this.consumptionL100km}, distanceKm: ${_this.distanceKm})';
}


}

/// @nodoc
abstract mixin class $CarCopyWith<$Res>  {
  factory $CarCopyWith(Car value, $Res Function(Car) _then) = _$CarCopyWithImpl;
@useResult
$Res call({
 String id, String make, String model, String variant, int priceEur, int firstRegistrationYear, int mileageKm, Fuel fuel, Transmission transmission, int powerPs, String color, String city, List<String> imageUrls, String description, bool isSold, DateTime listedAt, SellerType sellerType, String sellerPhone, List<Equipment> equipment, int? previousPriceEur, double? consumptionL100km, int? distanceKm
});




}
/// @nodoc
class _$CarCopyWithImpl<$Res>
    implements $CarCopyWith<$Res> {
  _$CarCopyWithImpl(this._self, this._then);

  final Car _self;
  final $Res Function(Car) _then;

/// Create a copy of Car
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? make = null,Object? model = null,Object? variant = null,Object? priceEur = null,Object? firstRegistrationYear = null,Object? mileageKm = null,Object? fuel = null,Object? transmission = null,Object? powerPs = null,Object? color = null,Object? city = null,Object? imageUrls = null,Object? description = null,Object? isSold = null,Object? listedAt = null,Object? sellerType = null,Object? sellerPhone = null,Object? equipment = null,Object? previousPriceEur = freezed,Object? consumptionL100km = freezed,Object? distanceKm = freezed,}) {
  return _then(Car(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,make: null == make ? _self.make : make // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,priceEur: null == priceEur ? _self.priceEur : priceEur // ignore: cast_nullable_to_non_nullable
as int,firstRegistrationYear: null == firstRegistrationYear ? _self.firstRegistrationYear : firstRegistrationYear // ignore: cast_nullable_to_non_nullable
as int,mileageKm: null == mileageKm ? _self.mileageKm : mileageKm // ignore: cast_nullable_to_non_nullable
as int,fuel: null == fuel ? _self.fuel : fuel // ignore: cast_nullable_to_non_nullable
as Fuel,transmission: null == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as Transmission,powerPs: null == powerPs ? _self.powerPs : powerPs // ignore: cast_nullable_to_non_nullable
as int,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,imageUrls: null == imageUrls ? _self.imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isSold: null == isSold ? _self.isSold : isSold // ignore: cast_nullable_to_non_nullable
as bool,listedAt: null == listedAt ? _self.listedAt : listedAt // ignore: cast_nullable_to_non_nullable
as DateTime,sellerType: null == sellerType ? _self.sellerType : sellerType // ignore: cast_nullable_to_non_nullable
as SellerType,sellerPhone: null == sellerPhone ? _self.sellerPhone : sellerPhone // ignore: cast_nullable_to_non_nullable
as String,equipment: null == equipment ? _self.equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<Equipment>,previousPriceEur: freezed == previousPriceEur ? _self.previousPriceEur : previousPriceEur // ignore: cast_nullable_to_non_nullable
as int?,consumptionL100km: freezed == consumptionL100km ? _self.consumptionL100km : consumptionL100km // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Car].
extension CarPatterns on Car {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Car value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Car() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Car value)  $default,){
final _that = this;
switch (_that) {
case _Car():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Car value)?  $default,){
final _that = this;
switch (_that) {
case _Car() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String make,  String model,  String variant,  int priceEur,  int firstRegistrationYear,  int mileageKm,  Fuel fuel,  Transmission transmission,  int powerPs,  String color,  String city,  List<String> imageUrls,  String description,  bool isSold,  DateTime listedAt,  SellerType sellerType,  String sellerPhone,  List<Equipment> equipment,  int? previousPriceEur,  double? consumptionL100km,  int? distanceKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Car() when $default != null:
return $default(_that.id,_that.make,_that.model,_that.variant,_that.priceEur,_that.firstRegistrationYear,_that.mileageKm,_that.fuel,_that.transmission,_that.powerPs,_that.color,_that.city,_that.imageUrls,_that.description,_that.isSold,_that.listedAt,_that.sellerType,_that.sellerPhone,_that.equipment,_that.previousPriceEur,_that.consumptionL100km,_that.distanceKm);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String make,  String model,  String variant,  int priceEur,  int firstRegistrationYear,  int mileageKm,  Fuel fuel,  Transmission transmission,  int powerPs,  String color,  String city,  List<String> imageUrls,  String description,  bool isSold,  DateTime listedAt,  SellerType sellerType,  String sellerPhone,  List<Equipment> equipment,  int? previousPriceEur,  double? consumptionL100km,  int? distanceKm)  $default,) {final _that = this;
switch (_that) {
case _Car():
return $default(_that.id,_that.make,_that.model,_that.variant,_that.priceEur,_that.firstRegistrationYear,_that.mileageKm,_that.fuel,_that.transmission,_that.powerPs,_that.color,_that.city,_that.imageUrls,_that.description,_that.isSold,_that.listedAt,_that.sellerType,_that.sellerPhone,_that.equipment,_that.previousPriceEur,_that.consumptionL100km,_that.distanceKm);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String make,  String model,  String variant,  int priceEur,  int firstRegistrationYear,  int mileageKm,  Fuel fuel,  Transmission transmission,  int powerPs,  String color,  String city,  List<String> imageUrls,  String description,  bool isSold,  DateTime listedAt,  SellerType sellerType,  String sellerPhone,  List<Equipment> equipment,  int? previousPriceEur,  double? consumptionL100km,  int? distanceKm)?  $default,) {final _that = this;
switch (_that) {
case _Car() when $default != null:
return $default(_that.id,_that.make,_that.model,_that.variant,_that.priceEur,_that.firstRegistrationYear,_that.mileageKm,_that.fuel,_that.transmission,_that.powerPs,_that.color,_that.city,_that.imageUrls,_that.description,_that.isSold,_that.listedAt,_that.sellerType,_that.sellerPhone,_that.equipment,_that.previousPriceEur,_that.consumptionL100km,_that.distanceKm);case _:
  return null;

}
}

}

/// @nodoc


class _Car extends Car {
  const _Car({required this.id, required this.make, required this.model, required this.variant, required this.priceEur, required this.firstRegistrationYear, required this.mileageKm, required this.fuel, required this.transmission, required this.powerPs, required this.color, required this.city, required  List<String> imageUrls, required this.description, required this.isSold, required this.listedAt, this.sellerType = SellerType.dealer, this.sellerPhone = '',  List<Equipment> equipment = const <Equipment>[], this.previousPriceEur, this.consumptionL100km, this.distanceKm}): _imageUrls = imageUrls,_equipment = equipment,super._();
  

@override final  String id;
@override final  String make;
@override final  String model;
@override final  String variant;
@override final  int priceEur;
@override final  int firstRegistrationYear;
@override final  int mileageKm;
@override final  Fuel fuel;
@override final  Transmission transmission;
@override final  int powerPs;
@override final  String color;
@override final  String city;
 final  List<String> _imageUrls;
@override List<String> get imageUrls {
  if (_imageUrls is EqualUnmodifiableListView) return _imageUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imageUrls);
}

@override final  String description;
@override final  bool isSold;
@override final  DateTime listedAt;
@override@JsonKey() final  SellerType sellerType;
@override@JsonKey() final  String sellerPhone;
/// Only the details request fills this; empty in search results.
 final  List<Equipment> _equipment;
/// Only the details request fills this; empty in search results.
@override@JsonKey() List<Equipment> get equipment {
  if (_equipment is EqualUnmodifiableListView) return _equipment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipment);
}

@override final  int? previousPriceEur;
@override final  double? consumptionL100km;
@override final  int? distanceKm;

/// Create a copy of Car
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarCopyWith<_Car> get copyWith => __$CarCopyWithImpl<_Car>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Car&&(identical(other.id, id) || other.id == id)&&(identical(other.make, make) || other.make == make)&&(identical(other.model, model) || other.model == model)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.priceEur, priceEur) || other.priceEur == priceEur)&&(identical(other.firstRegistrationYear, firstRegistrationYear) || other.firstRegistrationYear == firstRegistrationYear)&&(identical(other.mileageKm, mileageKm) || other.mileageKm == mileageKm)&&(identical(other.fuel, fuel) || other.fuel == fuel)&&(identical(other.transmission, transmission) || other.transmission == transmission)&&(identical(other.powerPs, powerPs) || other.powerPs == powerPs)&&(identical(other.color, color) || other.color == color)&&(identical(other.city, city) || other.city == city)&&const DeepCollectionEquality().equals(other.imageUrls, _imageUrls)&&(identical(other.description, description) || other.description == description)&&(identical(other.isSold, isSold) || other.isSold == isSold)&&(identical(other.listedAt, listedAt) || other.listedAt == listedAt)&&(identical(other.sellerType, sellerType) || other.sellerType == sellerType)&&(identical(other.sellerPhone, sellerPhone) || other.sellerPhone == sellerPhone)&&const DeepCollectionEquality().equals(other.equipment, _equipment)&&(identical(other.previousPriceEur, previousPriceEur) || other.previousPriceEur == previousPriceEur)&&(identical(other.consumptionL100km, consumptionL100km) || other.consumptionL100km == consumptionL100km)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,make,model,variant,priceEur,firstRegistrationYear,mileageKm,fuel,transmission,powerPs,color,city,const DeepCollectionEquality().hash(_imageUrls),description,isSold,listedAt,sellerType,sellerPhone,const DeepCollectionEquality().hash(_equipment),previousPriceEur,consumptionL100km,distanceKm]);
}

@override
String toString() {
    return 'Car(id: $id, make: $make, model: $model, variant: $variant, priceEur: $priceEur, firstRegistrationYear: $firstRegistrationYear, mileageKm: $mileageKm, fuel: $fuel, transmission: $transmission, powerPs: $powerPs, color: $color, city: $city, imageUrls: $imageUrls, description: $description, isSold: $isSold, listedAt: $listedAt, sellerType: $sellerType, sellerPhone: $sellerPhone, equipment: $equipment, previousPriceEur: $previousPriceEur, consumptionL100km: $consumptionL100km, distanceKm: $distanceKm)';
}


}

/// @nodoc
abstract mixin class _$CarCopyWith<$Res> implements $CarCopyWith<$Res> {
  factory _$CarCopyWith(_Car value, $Res Function(_Car) _then) = __$CarCopyWithImpl;
@override @useResult
$Res call({
 String id, String make, String model, String variant, int priceEur, int firstRegistrationYear, int mileageKm, Fuel fuel, Transmission transmission, int powerPs, String color, String city, List<String> imageUrls, String description, bool isSold, DateTime listedAt, SellerType sellerType, String sellerPhone, List<Equipment> equipment, int? previousPriceEur, double? consumptionL100km, int? distanceKm
});




}
/// @nodoc
class __$CarCopyWithImpl<$Res>
    implements _$CarCopyWith<$Res> {
  __$CarCopyWithImpl(this._self, this._then);

  final _Car _self;
  final $Res Function(_Car) _then;

/// Create a copy of Car
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? make = null,Object? model = null,Object? variant = null,Object? priceEur = null,Object? firstRegistrationYear = null,Object? mileageKm = null,Object? fuel = null,Object? transmission = null,Object? powerPs = null,Object? color = null,Object? city = null,Object? imageUrls = null,Object? description = null,Object? isSold = null,Object? listedAt = null,Object? sellerType = null,Object? sellerPhone = null,Object? equipment = null,Object? previousPriceEur = freezed,Object? consumptionL100km = freezed,Object? distanceKm = freezed,}) {
  return _then(_Car(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,make: null == make ? _self.make : make // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,priceEur: null == priceEur ? _self.priceEur : priceEur // ignore: cast_nullable_to_non_nullable
as int,firstRegistrationYear: null == firstRegistrationYear ? _self.firstRegistrationYear : firstRegistrationYear // ignore: cast_nullable_to_non_nullable
as int,mileageKm: null == mileageKm ? _self.mileageKm : mileageKm // ignore: cast_nullable_to_non_nullable
as int,fuel: null == fuel ? _self.fuel : fuel // ignore: cast_nullable_to_non_nullable
as Fuel,transmission: null == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as Transmission,powerPs: null == powerPs ? _self.powerPs : powerPs // ignore: cast_nullable_to_non_nullable
as int,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,imageUrls: null == imageUrls ? _self._imageUrls : imageUrls // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isSold: null == isSold ? _self.isSold : isSold // ignore: cast_nullable_to_non_nullable
as bool,listedAt: null == listedAt ? _self.listedAt : listedAt // ignore: cast_nullable_to_non_nullable
as DateTime,sellerType: null == sellerType ? _self.sellerType : sellerType // ignore: cast_nullable_to_non_nullable
as SellerType,sellerPhone: null == sellerPhone ? _self.sellerPhone : sellerPhone // ignore: cast_nullable_to_non_nullable
as String,equipment: null == equipment ? _self._equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<Equipment>,previousPriceEur: freezed == previousPriceEur ? _self.previousPriceEur : previousPriceEur // ignore: cast_nullable_to_non_nullable
as int?,consumptionL100km: freezed == consumptionL100km ? _self.consumptionL100km : consumptionL100km // ignore: cast_nullable_to_non_nullable
as double?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
