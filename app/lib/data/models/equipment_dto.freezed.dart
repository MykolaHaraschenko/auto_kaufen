// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'equipment_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EquipmentDto {

 String get id; String get category; String get name; String get group;
/// Create a copy of EquipmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EquipmentDtoCopyWith<EquipmentDto> get copyWith => _$EquipmentDtoCopyWithImpl<EquipmentDto>(this as EquipmentDto, _$identity);

  /// Serializes this EquipmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EquipmentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EquipmentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.group, _this.group) || other.group == _this.group));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EquipmentDto;
  return Object.hash(runtimeType,_this.id,_this.category,_this.name,_this.group);
}

@override
String toString() {
  final _this = this as EquipmentDto;
  return 'EquipmentDto(id: ${_this.id}, category: ${_this.category}, name: ${_this.name}, group: ${_this.group})';
}


}

/// @nodoc
abstract mixin class $EquipmentDtoCopyWith<$Res>  {
  factory $EquipmentDtoCopyWith(EquipmentDto value, $Res Function(EquipmentDto) _then) = _$EquipmentDtoCopyWithImpl;
@useResult
$Res call({
 String id, String category, String name, String group
});




}
/// @nodoc
class _$EquipmentDtoCopyWithImpl<$Res>
    implements $EquipmentDtoCopyWith<$Res> {
  _$EquipmentDtoCopyWithImpl(this._self, this._then);

  final EquipmentDto _self;
  final $Res Function(EquipmentDto) _then;

/// Create a copy of EquipmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? category = null,Object? name = null,Object? group = null,}) {
  return _then(EquipmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EquipmentDto].
extension EquipmentDtoPatterns on EquipmentDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EquipmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EquipmentDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EquipmentDto value)  $default,){
final _that = this;
switch (_that) {
case _EquipmentDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EquipmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _EquipmentDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String category,  String name,  String group)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EquipmentDto() when $default != null:
return $default(_that.id,_that.category,_that.name,_that.group);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String category,  String name,  String group)  $default,) {final _that = this;
switch (_that) {
case _EquipmentDto():
return $default(_that.id,_that.category,_that.name,_that.group);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String category,  String name,  String group)?  $default,) {final _that = this;
switch (_that) {
case _EquipmentDto() when $default != null:
return $default(_that.id,_that.category,_that.name,_that.group);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EquipmentDto implements EquipmentDto {
  const _EquipmentDto({required this.id, required this.category, required this.name, this.group = ''});
  factory _EquipmentDto.fromJson(Map<String, dynamic> json) => _$EquipmentDtoFromJson(json);

@override final  String id;
@override final  String category;
@override final  String name;
@override@JsonKey() final  String group;

/// Create a copy of EquipmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EquipmentDtoCopyWith<_EquipmentDto> get copyWith => __$EquipmentDtoCopyWithImpl<_EquipmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EquipmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EquipmentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.category, category) || other.category == category)&&(identical(other.name, name) || other.name == name)&&(identical(other.group, group) || other.group == group));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,category,name,group);
}

@override
String toString() {
    return 'EquipmentDto(id: $id, category: $category, name: $name, group: $group)';
}


}

/// @nodoc
abstract mixin class _$EquipmentDtoCopyWith<$Res> implements $EquipmentDtoCopyWith<$Res> {
  factory _$EquipmentDtoCopyWith(_EquipmentDto value, $Res Function(_EquipmentDto) _then) = __$EquipmentDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String category, String name, String group
});




}
/// @nodoc
class __$EquipmentDtoCopyWithImpl<$Res>
    implements _$EquipmentDtoCopyWith<$Res> {
  __$EquipmentDtoCopyWithImpl(this._self, this._then);

  final _EquipmentDto _self;
  final $Res Function(_EquipmentDto) _then;

/// Create a copy of EquipmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? category = null,Object? name = null,Object? group = null,}) {
  return _then(_EquipmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,group: null == group ? _self.group : group // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
