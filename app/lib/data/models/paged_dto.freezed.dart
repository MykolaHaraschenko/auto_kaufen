// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paged_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PagedDto<T> {

 List<T> get items; int get total; int get page; bool get hasMore;
/// Create a copy of PagedDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PagedDtoCopyWith<T, PagedDto<T>> get copyWith => _$PagedDtoCopyWithImpl<T, PagedDto<T>>(this as PagedDto<T>, _$identity);

  /// Serializes this PagedDto to a JSON map.
  Map<String, dynamic> toJson(Object? Function(T) toJsonT);


@override
bool operator ==(Object other) {
  final _this = this as PagedDto<T>;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PagedDto<T>&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PagedDto<T>;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.total,_this.page,_this.hasMore);
}

@override
String toString() {
  final _this = this as PagedDto<T>;
  return 'PagedDto<$T>(items: ${_this.items}, total: ${_this.total}, page: ${_this.page}, hasMore: ${_this.hasMore})';
}


}

/// @nodoc
abstract mixin class $PagedDtoCopyWith<T,$Res>  {
  factory $PagedDtoCopyWith(PagedDto<T> value, $Res Function(PagedDto<T>) _then) = _$PagedDtoCopyWithImpl;
@useResult
$Res call({
 List<T> items, int total, int page, bool hasMore
});




}
/// @nodoc
class _$PagedDtoCopyWithImpl<T,$Res>
    implements $PagedDtoCopyWith<T, $Res> {
  _$PagedDtoCopyWithImpl(this._self, this._then);

  final PagedDto<T> _self;
  final $Res Function(PagedDto<T>) _then;

/// Create a copy of PagedDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? total = null,Object? page = null,Object? hasMore = null,}) {
  return _then(PagedDto(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<T>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PagedDto].
extension PagedDtoPatterns<T> on PagedDto<T> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PagedDto<T> value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PagedDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PagedDto<T> value)  $default,){
final _that = this;
switch (_that) {
case _PagedDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PagedDto<T> value)?  $default,){
final _that = this;
switch (_that) {
case _PagedDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<T> items,  int total,  int page,  bool hasMore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PagedDto() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.hasMore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<T> items,  int total,  int page,  bool hasMore)  $default,) {final _that = this;
switch (_that) {
case _PagedDto():
return $default(_that.items,_that.total,_that.page,_that.hasMore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<T> items,  int total,  int page,  bool hasMore)?  $default,) {final _that = this;
switch (_that) {
case _PagedDto() when $default != null:
return $default(_that.items,_that.total,_that.page,_that.hasMore);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, genericArgumentFactories: true)
class _PagedDto<T> implements PagedDto<T> {
  const _PagedDto({required  List<T> items, required this.total, required this.page, required this.hasMore}): _items = items;
  factory _PagedDto.fromJson(Map<String, dynamic> json,T Function(Object?) fromJsonT) => _$PagedDtoFromJson(json,fromJsonT);

 final  List<T> _items;
@override List<T> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int total;
@override final  int page;
@override final  bool hasMore;

/// Create a copy of PagedDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PagedDtoCopyWith<T, _PagedDto<T>> get copyWith => __$PagedDtoCopyWithImpl<T, _PagedDto<T>>(this, _$identity);

@override
Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
  return _$PagedDtoToJson<T>(this, toJsonT);
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PagedDto<T>&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),total,page,hasMore);
}

@override
String toString() {
    return 'PagedDto<$T>(items: $items, total: $total, page: $page, hasMore: $hasMore)';
}


}

/// @nodoc
abstract mixin class _$PagedDtoCopyWith<T,$Res> implements $PagedDtoCopyWith<T, $Res> {
  factory _$PagedDtoCopyWith(_PagedDto<T> value, $Res Function(_PagedDto<T>) _then) = __$PagedDtoCopyWithImpl;
@override @useResult
$Res call({
 List<T> items, int total, int page, bool hasMore
});




}
/// @nodoc
class __$PagedDtoCopyWithImpl<T,$Res>
    implements _$PagedDtoCopyWith<T, $Res> {
  __$PagedDtoCopyWithImpl(this._self, this._then);

  final _PagedDto<T> _self;
  final $Res Function(_PagedDto<T>) _then;

/// Create a copy of PagedDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? total = null,Object? page = null,Object? hasMore = null,}) {
  return _then(_PagedDto<T>(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<T>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
