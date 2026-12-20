// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'price_point_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PricePointDto {

 DateTime get date; int get priceEur;
/// Create a copy of PricePointDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PricePointDtoCopyWith<PricePointDto> get copyWith => _$PricePointDtoCopyWithImpl<PricePointDto>(this as PricePointDto, _$identity);

  /// Serializes this PricePointDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PricePointDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PricePointDto&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.priceEur, _this.priceEur) || other.priceEur == _this.priceEur));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PricePointDto;
  return Object.hash(runtimeType,_this.date,_this.priceEur);
}

@override
String toString() {
  final _this = this as PricePointDto;
  return 'PricePointDto(date: ${_this.date}, priceEur: ${_this.priceEur})';
}


}

/// @nodoc
abstract mixin class $PricePointDtoCopyWith<$Res>  {
  factory $PricePointDtoCopyWith(PricePointDto value, $Res Function(PricePointDto) _then) = _$PricePointDtoCopyWithImpl;
@useResult
$Res call({
 DateTime date, int priceEur
});




}
/// @nodoc
class _$PricePointDtoCopyWithImpl<$Res>
    implements $PricePointDtoCopyWith<$Res> {
  _$PricePointDtoCopyWithImpl(this._self, this._then);

  final PricePointDto _self;
  final $Res Function(PricePointDto) _then;

/// Create a copy of PricePointDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? priceEur = null,}) {
  return _then(PricePointDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,priceEur: null == priceEur ? _self.priceEur : priceEur // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PricePointDto].
extension PricePointDtoPatterns on PricePointDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PricePointDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PricePointDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PricePointDto value)  $default,){
final _that = this;
switch (_that) {
case _PricePointDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PricePointDto value)?  $default,){
final _that = this;
switch (_that) {
case _PricePointDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int priceEur)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PricePointDto() when $default != null:
return $default(_that.date,_that.priceEur);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int priceEur)  $default,) {final _that = this;
switch (_that) {
case _PricePointDto():
return $default(_that.date,_that.priceEur);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int priceEur)?  $default,) {final _that = this;
switch (_that) {
case _PricePointDto() when $default != null:
return $default(_that.date,_that.priceEur);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _PricePointDto implements PricePointDto {
  const _PricePointDto({required this.date, required this.priceEur});
  factory _PricePointDto.fromJson(Map<String, dynamic> json) => _$PricePointDtoFromJson(json);

@override final  DateTime date;
@override final  int priceEur;

/// Create a copy of PricePointDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PricePointDtoCopyWith<_PricePointDto> get copyWith => __$PricePointDtoCopyWithImpl<_PricePointDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PricePointDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PricePointDto&&(identical(other.date, date) || other.date == date)&&(identical(other.priceEur, priceEur) || other.priceEur == priceEur));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,priceEur);
}

@override
String toString() {
    return 'PricePointDto(date: $date, priceEur: $priceEur)';
}


}

/// @nodoc
abstract mixin class _$PricePointDtoCopyWith<$Res> implements $PricePointDtoCopyWith<$Res> {
  factory _$PricePointDtoCopyWith(_PricePointDto value, $Res Function(_PricePointDto) _then) = __$PricePointDtoCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int priceEur
});




}
/// @nodoc
class __$PricePointDtoCopyWithImpl<$Res>
    implements _$PricePointDtoCopyWith<$Res> {
  __$PricePointDtoCopyWithImpl(this._self, this._then);

  final _PricePointDto _self;
  final $Res Function(_PricePointDto) _then;

/// Create a copy of PricePointDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? priceEur = null,}) {
  return _then(_PricePointDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,priceEur: null == priceEur ? _self.priceEur : priceEur // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
