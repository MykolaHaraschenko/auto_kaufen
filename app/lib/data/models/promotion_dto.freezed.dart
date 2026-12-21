// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promotion_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PromotionDto {

 String get id; String get title; String get headline; String get subtitle; String get badge; String get circleBadge; String get icon; String get accent; String get carLabel; List<PromotionBenefitDto> get benefits; CarDto? get car;
/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromotionDtoCopyWith<PromotionDto> get copyWith => _$PromotionDtoCopyWithImpl<PromotionDto>(this as PromotionDto, _$identity);

  /// Serializes this PromotionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PromotionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromotionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.headline, _this.headline) || other.headline == _this.headline)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.badge, _this.badge) || other.badge == _this.badge)&&(identical(other.circleBadge, _this.circleBadge) || other.circleBadge == _this.circleBadge)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.accent, _this.accent) || other.accent == _this.accent)&&(identical(other.carLabel, _this.carLabel) || other.carLabel == _this.carLabel)&&const DeepCollectionEquality().equals(other.benefits, _this.benefits)&&(identical(other.car, _this.car) || other.car == _this.car));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PromotionDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.headline,_this.subtitle,_this.badge,_this.circleBadge,_this.icon,_this.accent,_this.carLabel,const DeepCollectionEquality().hash(_this.benefits),_this.car);
}

@override
String toString() {
  final _this = this as PromotionDto;
  return 'PromotionDto(id: ${_this.id}, title: ${_this.title}, headline: ${_this.headline}, subtitle: ${_this.subtitle}, badge: ${_this.badge}, circleBadge: ${_this.circleBadge}, icon: ${_this.icon}, accent: ${_this.accent}, carLabel: ${_this.carLabel}, benefits: ${_this.benefits}, car: ${_this.car})';
}


}

/// @nodoc
abstract mixin class $PromotionDtoCopyWith<$Res>  {
  factory $PromotionDtoCopyWith(PromotionDto value, $Res Function(PromotionDto) _then) = _$PromotionDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String headline, String subtitle, String badge, String circleBadge, String icon, String accent, String carLabel, List<PromotionBenefitDto> benefits, CarDto? car
});


$CarDtoCopyWith<$Res>? get car;

}
/// @nodoc
class _$PromotionDtoCopyWithImpl<$Res>
    implements $PromotionDtoCopyWith<$Res> {
  _$PromotionDtoCopyWithImpl(this._self, this._then);

  final PromotionDto _self;
  final $Res Function(PromotionDto) _then;

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? headline = null,Object? subtitle = null,Object? badge = null,Object? circleBadge = null,Object? icon = null,Object? accent = null,Object? carLabel = null,Object? benefits = null,Object? car = freezed,}) {
  return _then(PromotionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String,circleBadge: null == circleBadge ? _self.circleBadge : circleBadge // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as String,carLabel: null == carLabel ? _self.carLabel : carLabel // ignore: cast_nullable_to_non_nullable
as String,benefits: null == benefits ? _self.benefits : benefits // ignore: cast_nullable_to_non_nullable
as List<PromotionBenefitDto>,car: freezed == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as CarDto?,
  ));
}
/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarDtoCopyWith<$Res>? get car {
    if (_self.car == null) {
    return null;
  }

  return $CarDtoCopyWith<$Res>(_self.car!, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}


/// Adds pattern-matching-related methods to [PromotionDto].
extension PromotionDtoPatterns on PromotionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromotionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromotionDto value)  $default,){
final _that = this;
switch (_that) {
case _PromotionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromotionDto value)?  $default,){
final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String headline,  String subtitle,  String badge,  String circleBadge,  String icon,  String accent,  String carLabel,  List<PromotionBenefitDto> benefits,  CarDto? car)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
return $default(_that.id,_that.title,_that.headline,_that.subtitle,_that.badge,_that.circleBadge,_that.icon,_that.accent,_that.carLabel,_that.benefits,_that.car);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String headline,  String subtitle,  String badge,  String circleBadge,  String icon,  String accent,  String carLabel,  List<PromotionBenefitDto> benefits,  CarDto? car)  $default,) {final _that = this;
switch (_that) {
case _PromotionDto():
return $default(_that.id,_that.title,_that.headline,_that.subtitle,_that.badge,_that.circleBadge,_that.icon,_that.accent,_that.carLabel,_that.benefits,_that.car);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String headline,  String subtitle,  String badge,  String circleBadge,  String icon,  String accent,  String carLabel,  List<PromotionBenefitDto> benefits,  CarDto? car)?  $default,) {final _that = this;
switch (_that) {
case _PromotionDto() when $default != null:
return $default(_that.id,_that.title,_that.headline,_that.subtitle,_that.badge,_that.circleBadge,_that.icon,_that.accent,_that.carLabel,_that.benefits,_that.car);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _PromotionDto implements PromotionDto {
  const _PromotionDto({required this.id, required this.title, required this.headline, this.subtitle = '', this.badge = '', this.circleBadge = '', this.icon = '', this.accent = '', this.carLabel = '',  List<PromotionBenefitDto> benefits = const <PromotionBenefitDto>[], this.car}): _benefits = benefits;
  factory _PromotionDto.fromJson(Map<String, dynamic> json) => _$PromotionDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String headline;
@override@JsonKey() final  String subtitle;
@override@JsonKey() final  String badge;
@override@JsonKey() final  String circleBadge;
@override@JsonKey() final  String icon;
@override@JsonKey() final  String accent;
@override@JsonKey() final  String carLabel;
 final  List<PromotionBenefitDto> _benefits;
@override@JsonKey() List<PromotionBenefitDto> get benefits {
  if (_benefits is EqualUnmodifiableListView) return _benefits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_benefits);
}

@override final  CarDto? car;

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromotionDtoCopyWith<_PromotionDto> get copyWith => __$PromotionDtoCopyWithImpl<_PromotionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromotionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromotionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.headline, headline) || other.headline == headline)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.badge, badge) || other.badge == badge)&&(identical(other.circleBadge, circleBadge) || other.circleBadge == circleBadge)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.accent, accent) || other.accent == accent)&&(identical(other.carLabel, carLabel) || other.carLabel == carLabel)&&const DeepCollectionEquality().equals(other.benefits, _benefits)&&(identical(other.car, car) || other.car == car));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,headline,subtitle,badge,circleBadge,icon,accent,carLabel,const DeepCollectionEquality().hash(_benefits),car);
}

@override
String toString() {
    return 'PromotionDto(id: $id, title: $title, headline: $headline, subtitle: $subtitle, badge: $badge, circleBadge: $circleBadge, icon: $icon, accent: $accent, carLabel: $carLabel, benefits: $benefits, car: $car)';
}


}

/// @nodoc
abstract mixin class _$PromotionDtoCopyWith<$Res> implements $PromotionDtoCopyWith<$Res> {
  factory _$PromotionDtoCopyWith(_PromotionDto value, $Res Function(_PromotionDto) _then) = __$PromotionDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String headline, String subtitle, String badge, String circleBadge, String icon, String accent, String carLabel, List<PromotionBenefitDto> benefits, CarDto? car
});


@override $CarDtoCopyWith<$Res>? get car;

}
/// @nodoc
class __$PromotionDtoCopyWithImpl<$Res>
    implements _$PromotionDtoCopyWith<$Res> {
  __$PromotionDtoCopyWithImpl(this._self, this._then);

  final _PromotionDto _self;
  final $Res Function(_PromotionDto) _then;

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? headline = null,Object? subtitle = null,Object? badge = null,Object? circleBadge = null,Object? icon = null,Object? accent = null,Object? carLabel = null,Object? benefits = null,Object? car = freezed,}) {
  return _then(_PromotionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,headline: null == headline ? _self.headline : headline // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,badge: null == badge ? _self.badge : badge // ignore: cast_nullable_to_non_nullable
as String,circleBadge: null == circleBadge ? _self.circleBadge : circleBadge // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as String,carLabel: null == carLabel ? _self.carLabel : carLabel // ignore: cast_nullable_to_non_nullable
as String,benefits: null == benefits ? _self._benefits : benefits // ignore: cast_nullable_to_non_nullable
as List<PromotionBenefitDto>,car: freezed == car ? _self.car : car // ignore: cast_nullable_to_non_nullable
as CarDto?,
  ));
}

/// Create a copy of PromotionDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CarDtoCopyWith<$Res>? get car {
    if (_self.car == null) {
    return null;
  }

  return $CarDtoCopyWith<$Res>(_self.car!, (value) {
    return _then(_self.copyWith(car: value));
  });
}
}


/// @nodoc
mixin _$PromotionBenefitDto {

 String get text; String get icon; bool get highlight;
/// Create a copy of PromotionBenefitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromotionBenefitDtoCopyWith<PromotionBenefitDto> get copyWith => _$PromotionBenefitDtoCopyWithImpl<PromotionBenefitDto>(this as PromotionBenefitDto, _$identity);

  /// Serializes this PromotionBenefitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PromotionBenefitDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromotionBenefitDto&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.highlight, _this.highlight) || other.highlight == _this.highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PromotionBenefitDto;
  return Object.hash(runtimeType,_this.text,_this.icon,_this.highlight);
}

@override
String toString() {
  final _this = this as PromotionBenefitDto;
  return 'PromotionBenefitDto(text: ${_this.text}, icon: ${_this.icon}, highlight: ${_this.highlight})';
}


}

/// @nodoc
abstract mixin class $PromotionBenefitDtoCopyWith<$Res>  {
  factory $PromotionBenefitDtoCopyWith(PromotionBenefitDto value, $Res Function(PromotionBenefitDto) _then) = _$PromotionBenefitDtoCopyWithImpl;
@useResult
$Res call({
 String text, String icon, bool highlight
});




}
/// @nodoc
class _$PromotionBenefitDtoCopyWithImpl<$Res>
    implements $PromotionBenefitDtoCopyWith<$Res> {
  _$PromotionBenefitDtoCopyWithImpl(this._self, this._then);

  final PromotionBenefitDto _self;
  final $Res Function(PromotionBenefitDto) _then;

/// Create a copy of PromotionBenefitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? icon = null,Object? highlight = null,}) {
  return _then(PromotionBenefitDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,highlight: null == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PromotionBenefitDto].
extension PromotionBenefitDtoPatterns on PromotionBenefitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromotionBenefitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromotionBenefitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromotionBenefitDto value)  $default,){
final _that = this;
switch (_that) {
case _PromotionBenefitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromotionBenefitDto value)?  $default,){
final _that = this;
switch (_that) {
case _PromotionBenefitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  String icon,  bool highlight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromotionBenefitDto() when $default != null:
return $default(_that.text,_that.icon,_that.highlight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  String icon,  bool highlight)  $default,) {final _that = this;
switch (_that) {
case _PromotionBenefitDto():
return $default(_that.text,_that.icon,_that.highlight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  String icon,  bool highlight)?  $default,) {final _that = this;
switch (_that) {
case _PromotionBenefitDto() when $default != null:
return $default(_that.text,_that.icon,_that.highlight);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PromotionBenefitDto implements PromotionBenefitDto {
  const _PromotionBenefitDto({required this.text, this.icon = '', this.highlight = false});
  factory _PromotionBenefitDto.fromJson(Map<String, dynamic> json) => _$PromotionBenefitDtoFromJson(json);

@override final  String text;
@override@JsonKey() final  String icon;
@override@JsonKey() final  bool highlight;

/// Create a copy of PromotionBenefitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromotionBenefitDtoCopyWith<_PromotionBenefitDto> get copyWith => __$PromotionBenefitDtoCopyWithImpl<_PromotionBenefitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromotionBenefitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromotionBenefitDto&&(identical(other.text, text) || other.text == text)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.highlight, highlight) || other.highlight == highlight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,icon,highlight);
}

@override
String toString() {
    return 'PromotionBenefitDto(text: $text, icon: $icon, highlight: $highlight)';
}


}

/// @nodoc
abstract mixin class _$PromotionBenefitDtoCopyWith<$Res> implements $PromotionBenefitDtoCopyWith<$Res> {
  factory _$PromotionBenefitDtoCopyWith(_PromotionBenefitDto value, $Res Function(_PromotionBenefitDto) _then) = __$PromotionBenefitDtoCopyWithImpl;
@override @useResult
$Res call({
 String text, String icon, bool highlight
});




}
/// @nodoc
class __$PromotionBenefitDtoCopyWithImpl<$Res>
    implements _$PromotionBenefitDtoCopyWith<$Res> {
  __$PromotionBenefitDtoCopyWithImpl(this._self, this._then);

  final _PromotionBenefitDto _self;
  final $Res Function(_PromotionBenefitDto) _then;

/// Create a copy of PromotionBenefitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? icon = null,Object? highlight = null,}) {
  return _then(_PromotionBenefitDto(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,highlight: null == highlight ? _self.highlight : highlight // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
