// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watchlist_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WatchlistEntry {

 String get carId; int get priceAtSubscribeEur; DateTime get subscribedAt; int get lastSeenPriceEur; bool get lastSeenSold;
/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchlistEntryCopyWith<WatchlistEntry> get copyWith => _$WatchlistEntryCopyWithImpl<WatchlistEntry>(this as WatchlistEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WatchlistEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchlistEntry&&(identical(other.carId, _this.carId) || other.carId == _this.carId)&&(identical(other.priceAtSubscribeEur, _this.priceAtSubscribeEur) || other.priceAtSubscribeEur == _this.priceAtSubscribeEur)&&(identical(other.subscribedAt, _this.subscribedAt) || other.subscribedAt == _this.subscribedAt)&&(identical(other.lastSeenPriceEur, _this.lastSeenPriceEur) || other.lastSeenPriceEur == _this.lastSeenPriceEur)&&(identical(other.lastSeenSold, _this.lastSeenSold) || other.lastSeenSold == _this.lastSeenSold));
}


@override
int get hashCode {
  final _this = this as WatchlistEntry;
  return Object.hash(runtimeType,_this.carId,_this.priceAtSubscribeEur,_this.subscribedAt,_this.lastSeenPriceEur,_this.lastSeenSold);
}

@override
String toString() {
  final _this = this as WatchlistEntry;
  return 'WatchlistEntry(carId: ${_this.carId}, priceAtSubscribeEur: ${_this.priceAtSubscribeEur}, subscribedAt: ${_this.subscribedAt}, lastSeenPriceEur: ${_this.lastSeenPriceEur}, lastSeenSold: ${_this.lastSeenSold})';
}


}

/// @nodoc
abstract mixin class $WatchlistEntryCopyWith<$Res>  {
  factory $WatchlistEntryCopyWith(WatchlistEntry value, $Res Function(WatchlistEntry) _then) = _$WatchlistEntryCopyWithImpl;
@useResult
$Res call({
 String carId, int priceAtSubscribeEur, DateTime subscribedAt, int lastSeenPriceEur, bool lastSeenSold
});




}
/// @nodoc
class _$WatchlistEntryCopyWithImpl<$Res>
    implements $WatchlistEntryCopyWith<$Res> {
  _$WatchlistEntryCopyWithImpl(this._self, this._then);

  final WatchlistEntry _self;
  final $Res Function(WatchlistEntry) _then;

/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? carId = null,Object? priceAtSubscribeEur = null,Object? subscribedAt = null,Object? lastSeenPriceEur = null,Object? lastSeenSold = null,}) {
  return _then(WatchlistEntry(
carId: null == carId ? _self.carId : carId // ignore: cast_nullable_to_non_nullable
as String,priceAtSubscribeEur: null == priceAtSubscribeEur ? _self.priceAtSubscribeEur : priceAtSubscribeEur // ignore: cast_nullable_to_non_nullable
as int,subscribedAt: null == subscribedAt ? _self.subscribedAt : subscribedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenPriceEur: null == lastSeenPriceEur ? _self.lastSeenPriceEur : lastSeenPriceEur // ignore: cast_nullable_to_non_nullable
as int,lastSeenSold: null == lastSeenSold ? _self.lastSeenSold : lastSeenSold // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WatchlistEntry].
extension WatchlistEntryPatterns on WatchlistEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WatchlistEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WatchlistEntry value)  $default,){
final _that = this;
switch (_that) {
case _WatchlistEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WatchlistEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String carId,  int priceAtSubscribeEur,  DateTime subscribedAt,  int lastSeenPriceEur,  bool lastSeenSold)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
return $default(_that.carId,_that.priceAtSubscribeEur,_that.subscribedAt,_that.lastSeenPriceEur,_that.lastSeenSold);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String carId,  int priceAtSubscribeEur,  DateTime subscribedAt,  int lastSeenPriceEur,  bool lastSeenSold)  $default,) {final _that = this;
switch (_that) {
case _WatchlistEntry():
return $default(_that.carId,_that.priceAtSubscribeEur,_that.subscribedAt,_that.lastSeenPriceEur,_that.lastSeenSold);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String carId,  int priceAtSubscribeEur,  DateTime subscribedAt,  int lastSeenPriceEur,  bool lastSeenSold)?  $default,) {final _that = this;
switch (_that) {
case _WatchlistEntry() when $default != null:
return $default(_that.carId,_that.priceAtSubscribeEur,_that.subscribedAt,_that.lastSeenPriceEur,_that.lastSeenSold);case _:
  return null;

}
}

}

/// @nodoc


class _WatchlistEntry implements WatchlistEntry {
  const _WatchlistEntry({required this.carId, required this.priceAtSubscribeEur, required this.subscribedAt, required this.lastSeenPriceEur, this.lastSeenSold = false});
  

@override final  String carId;
@override final  int priceAtSubscribeEur;
@override final  DateTime subscribedAt;
@override final  int lastSeenPriceEur;
@override@JsonKey() final  bool lastSeenSold;

/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchlistEntryCopyWith<_WatchlistEntry> get copyWith => __$WatchlistEntryCopyWithImpl<_WatchlistEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchlistEntry&&(identical(other.carId, carId) || other.carId == carId)&&(identical(other.priceAtSubscribeEur, priceAtSubscribeEur) || other.priceAtSubscribeEur == priceAtSubscribeEur)&&(identical(other.subscribedAt, subscribedAt) || other.subscribedAt == subscribedAt)&&(identical(other.lastSeenPriceEur, lastSeenPriceEur) || other.lastSeenPriceEur == lastSeenPriceEur)&&(identical(other.lastSeenSold, lastSeenSold) || other.lastSeenSold == lastSeenSold));
}


@override
int get hashCode {
    return Object.hash(runtimeType,carId,priceAtSubscribeEur,subscribedAt,lastSeenPriceEur,lastSeenSold);
}

@override
String toString() {
    return 'WatchlistEntry(carId: $carId, priceAtSubscribeEur: $priceAtSubscribeEur, subscribedAt: $subscribedAt, lastSeenPriceEur: $lastSeenPriceEur, lastSeenSold: $lastSeenSold)';
}


}

/// @nodoc
abstract mixin class _$WatchlistEntryCopyWith<$Res> implements $WatchlistEntryCopyWith<$Res> {
  factory _$WatchlistEntryCopyWith(_WatchlistEntry value, $Res Function(_WatchlistEntry) _then) = __$WatchlistEntryCopyWithImpl;
@override @useResult
$Res call({
 String carId, int priceAtSubscribeEur, DateTime subscribedAt, int lastSeenPriceEur, bool lastSeenSold
});




}
/// @nodoc
class __$WatchlistEntryCopyWithImpl<$Res>
    implements _$WatchlistEntryCopyWith<$Res> {
  __$WatchlistEntryCopyWithImpl(this._self, this._then);

  final _WatchlistEntry _self;
  final $Res Function(_WatchlistEntry) _then;

/// Create a copy of WatchlistEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? carId = null,Object? priceAtSubscribeEur = null,Object? subscribedAt = null,Object? lastSeenPriceEur = null,Object? lastSeenSold = null,}) {
  return _then(_WatchlistEntry(
carId: null == carId ? _self.carId : carId // ignore: cast_nullable_to_non_nullable
as String,priceAtSubscribeEur: null == priceAtSubscribeEur ? _self.priceAtSubscribeEur : priceAtSubscribeEur // ignore: cast_nullable_to_non_nullable
as int,subscribedAt: null == subscribedAt ? _self.subscribedAt : subscribedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastSeenPriceEur: null == lastSeenPriceEur ? _self.lastSeenPriceEur : lastSeenPriceEur // ignore: cast_nullable_to_non_nullable
as int,lastSeenSold: null == lastSeenSold ? _self.lastSeenSold : lastSeenSold // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
