// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchFilter {

 String get query; Set<String> get makes; Set<String> get models; Set<Fuel> get fuels; SortOrder get sort; int? get priceMinEur; int? get priceMaxEur; int? get yearMin; int? get yearMax; int? get mileageMaxKm; Transmission? get transmission;
/// Create a copy of SearchFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchFilterCopyWith<SearchFilter> get copyWith => _$SearchFilterCopyWithImpl<SearchFilter>(this as SearchFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchFilter&&(identical(other.query, _this.query) || other.query == _this.query)&&const DeepCollectionEquality().equals(other.makes, _this.makes)&&const DeepCollectionEquality().equals(other.models, _this.models)&&const DeepCollectionEquality().equals(other.fuels, _this.fuels)&&(identical(other.sort, _this.sort) || other.sort == _this.sort)&&(identical(other.priceMinEur, _this.priceMinEur) || other.priceMinEur == _this.priceMinEur)&&(identical(other.priceMaxEur, _this.priceMaxEur) || other.priceMaxEur == _this.priceMaxEur)&&(identical(other.yearMin, _this.yearMin) || other.yearMin == _this.yearMin)&&(identical(other.yearMax, _this.yearMax) || other.yearMax == _this.yearMax)&&(identical(other.mileageMaxKm, _this.mileageMaxKm) || other.mileageMaxKm == _this.mileageMaxKm)&&(identical(other.transmission, _this.transmission) || other.transmission == _this.transmission));
}


@override
int get hashCode {
  final _this = this as SearchFilter;
  return Object.hash(runtimeType,_this.query,const DeepCollectionEquality().hash(_this.makes),const DeepCollectionEquality().hash(_this.models),const DeepCollectionEquality().hash(_this.fuels),_this.sort,_this.priceMinEur,_this.priceMaxEur,_this.yearMin,_this.yearMax,_this.mileageMaxKm,_this.transmission);
}

@override
String toString() {
  final _this = this as SearchFilter;
  return 'SearchFilter(query: ${_this.query}, makes: ${_this.makes}, models: ${_this.models}, fuels: ${_this.fuels}, sort: ${_this.sort}, priceMinEur: ${_this.priceMinEur}, priceMaxEur: ${_this.priceMaxEur}, yearMin: ${_this.yearMin}, yearMax: ${_this.yearMax}, mileageMaxKm: ${_this.mileageMaxKm}, transmission: ${_this.transmission})';
}


}

/// @nodoc
abstract mixin class $SearchFilterCopyWith<$Res>  {
  factory $SearchFilterCopyWith(SearchFilter value, $Res Function(SearchFilter) _then) = _$SearchFilterCopyWithImpl;
@useResult
$Res call({
 String query, Set<String> makes, Set<String> models, Set<Fuel> fuels, SortOrder sort, int? priceMinEur, int? priceMaxEur, int? yearMin, int? yearMax, int? mileageMaxKm, Transmission? transmission
});




}
/// @nodoc
class _$SearchFilterCopyWithImpl<$Res>
    implements $SearchFilterCopyWith<$Res> {
  _$SearchFilterCopyWithImpl(this._self, this._then);

  final SearchFilter _self;
  final $Res Function(SearchFilter) _then;

/// Create a copy of SearchFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? makes = null,Object? models = null,Object? fuels = null,Object? sort = null,Object? priceMinEur = freezed,Object? priceMaxEur = freezed,Object? yearMin = freezed,Object? yearMax = freezed,Object? mileageMaxKm = freezed,Object? transmission = freezed,}) {
  return _then(SearchFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,makes: null == makes ? _self.makes : makes // ignore: cast_nullable_to_non_nullable
as Set<String>,models: null == models ? _self.models : models // ignore: cast_nullable_to_non_nullable
as Set<String>,fuels: null == fuels ? _self.fuels : fuels // ignore: cast_nullable_to_non_nullable
as Set<Fuel>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as SortOrder,priceMinEur: freezed == priceMinEur ? _self.priceMinEur : priceMinEur // ignore: cast_nullable_to_non_nullable
as int?,priceMaxEur: freezed == priceMaxEur ? _self.priceMaxEur : priceMaxEur // ignore: cast_nullable_to_non_nullable
as int?,yearMin: freezed == yearMin ? _self.yearMin : yearMin // ignore: cast_nullable_to_non_nullable
as int?,yearMax: freezed == yearMax ? _self.yearMax : yearMax // ignore: cast_nullable_to_non_nullable
as int?,mileageMaxKm: freezed == mileageMaxKm ? _self.mileageMaxKm : mileageMaxKm // ignore: cast_nullable_to_non_nullable
as int?,transmission: freezed == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as Transmission?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchFilter].
extension SearchFilterPatterns on SearchFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchFilter value)  $default,){
final _that = this;
switch (_that) {
case _SearchFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchFilter value)?  $default,){
final _that = this;
switch (_that) {
case _SearchFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  Set<String> makes,  Set<String> models,  Set<Fuel> fuels,  SortOrder sort,  int? priceMinEur,  int? priceMaxEur,  int? yearMin,  int? yearMax,  int? mileageMaxKm,  Transmission? transmission)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchFilter() when $default != null:
return $default(_that.query,_that.makes,_that.models,_that.fuels,_that.sort,_that.priceMinEur,_that.priceMaxEur,_that.yearMin,_that.yearMax,_that.mileageMaxKm,_that.transmission);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  Set<String> makes,  Set<String> models,  Set<Fuel> fuels,  SortOrder sort,  int? priceMinEur,  int? priceMaxEur,  int? yearMin,  int? yearMax,  int? mileageMaxKm,  Transmission? transmission)  $default,) {final _that = this;
switch (_that) {
case _SearchFilter():
return $default(_that.query,_that.makes,_that.models,_that.fuels,_that.sort,_that.priceMinEur,_that.priceMaxEur,_that.yearMin,_that.yearMax,_that.mileageMaxKm,_that.transmission);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  Set<String> makes,  Set<String> models,  Set<Fuel> fuels,  SortOrder sort,  int? priceMinEur,  int? priceMaxEur,  int? yearMin,  int? yearMax,  int? mileageMaxKm,  Transmission? transmission)?  $default,) {final _that = this;
switch (_that) {
case _SearchFilter() when $default != null:
return $default(_that.query,_that.makes,_that.models,_that.fuels,_that.sort,_that.priceMinEur,_that.priceMaxEur,_that.yearMin,_that.yearMax,_that.mileageMaxKm,_that.transmission);case _:
  return null;

}
}

}

/// @nodoc


class _SearchFilter extends SearchFilter {
  const _SearchFilter({this.query = '',  Set<String> makes = const <String>{},  Set<String> models = const <String>{},  Set<Fuel> fuels = const <Fuel>{}, this.sort = SortOrder.newest, this.priceMinEur, this.priceMaxEur, this.yearMin, this.yearMax, this.mileageMaxKm, this.transmission}): _makes = makes,_models = models,_fuels = fuels,super._();
  

@override@JsonKey() final  String query;
 final  Set<String> _makes;
@override@JsonKey() Set<String> get makes {
  if (_makes is EqualUnmodifiableSetView) return _makes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_makes);
}

 final  Set<String> _models;
@override@JsonKey() Set<String> get models {
  if (_models is EqualUnmodifiableSetView) return _models;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_models);
}

 final  Set<Fuel> _fuels;
@override@JsonKey() Set<Fuel> get fuels {
  if (_fuels is EqualUnmodifiableSetView) return _fuels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_fuels);
}

@override@JsonKey() final  SortOrder sort;
@override final  int? priceMinEur;
@override final  int? priceMaxEur;
@override final  int? yearMin;
@override final  int? yearMax;
@override final  int? mileageMaxKm;
@override final  Transmission? transmission;

/// Create a copy of SearchFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchFilterCopyWith<_SearchFilter> get copyWith => __$SearchFilterCopyWithImpl<_SearchFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchFilter&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.makes, _makes)&&const DeepCollectionEquality().equals(other.models, _models)&&const DeepCollectionEquality().equals(other.fuels, _fuels)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.priceMinEur, priceMinEur) || other.priceMinEur == priceMinEur)&&(identical(other.priceMaxEur, priceMaxEur) || other.priceMaxEur == priceMaxEur)&&(identical(other.yearMin, yearMin) || other.yearMin == yearMin)&&(identical(other.yearMax, yearMax) || other.yearMax == yearMax)&&(identical(other.mileageMaxKm, mileageMaxKm) || other.mileageMaxKm == mileageMaxKm)&&(identical(other.transmission, transmission) || other.transmission == transmission));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_makes),const DeepCollectionEquality().hash(_models),const DeepCollectionEquality().hash(_fuels),sort,priceMinEur,priceMaxEur,yearMin,yearMax,mileageMaxKm,transmission);
}

@override
String toString() {
    return 'SearchFilter(query: $query, makes: $makes, models: $models, fuels: $fuels, sort: $sort, priceMinEur: $priceMinEur, priceMaxEur: $priceMaxEur, yearMin: $yearMin, yearMax: $yearMax, mileageMaxKm: $mileageMaxKm, transmission: $transmission)';
}


}

/// @nodoc
abstract mixin class _$SearchFilterCopyWith<$Res> implements $SearchFilterCopyWith<$Res> {
  factory _$SearchFilterCopyWith(_SearchFilter value, $Res Function(_SearchFilter) _then) = __$SearchFilterCopyWithImpl;
@override @useResult
$Res call({
 String query, Set<String> makes, Set<String> models, Set<Fuel> fuels, SortOrder sort, int? priceMinEur, int? priceMaxEur, int? yearMin, int? yearMax, int? mileageMaxKm, Transmission? transmission
});




}
/// @nodoc
class __$SearchFilterCopyWithImpl<$Res>
    implements _$SearchFilterCopyWith<$Res> {
  __$SearchFilterCopyWithImpl(this._self, this._then);

  final _SearchFilter _self;
  final $Res Function(_SearchFilter) _then;

/// Create a copy of SearchFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? makes = null,Object? models = null,Object? fuels = null,Object? sort = null,Object? priceMinEur = freezed,Object? priceMaxEur = freezed,Object? yearMin = freezed,Object? yearMax = freezed,Object? mileageMaxKm = freezed,Object? transmission = freezed,}) {
  return _then(_SearchFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,makes: null == makes ? _self._makes : makes // ignore: cast_nullable_to_non_nullable
as Set<String>,models: null == models ? _self._models : models // ignore: cast_nullable_to_non_nullable
as Set<String>,fuels: null == fuels ? _self._fuels : fuels // ignore: cast_nullable_to_non_nullable
as Set<Fuel>,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as SortOrder,priceMinEur: freezed == priceMinEur ? _self.priceMinEur : priceMinEur // ignore: cast_nullable_to_non_nullable
as int?,priceMaxEur: freezed == priceMaxEur ? _self.priceMaxEur : priceMaxEur // ignore: cast_nullable_to_non_nullable
as int?,yearMin: freezed == yearMin ? _self.yearMin : yearMin // ignore: cast_nullable_to_non_nullable
as int?,yearMax: freezed == yearMax ? _self.yearMax : yearMax // ignore: cast_nullable_to_non_nullable
as int?,mileageMaxKm: freezed == mileageMaxKm ? _self.mileageMaxKm : mileageMaxKm // ignore: cast_nullable_to_non_nullable
as int?,transmission: freezed == transmission ? _self.transmission : transmission // ignore: cast_nullable_to_non_nullable
as Transmission?,
  ));
}


}

// dart format on
