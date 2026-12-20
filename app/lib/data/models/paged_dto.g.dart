// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paged_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PagedDto<T> _$PagedDtoFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => _PagedDto<T>(
  items: (json['items'] as List<dynamic>).map(fromJsonT).toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  hasMore: json['has_more'] as bool,
);

Map<String, dynamic> _$PagedDtoToJson<T>(
  _PagedDto<T> instance,
  Object? Function(T value) toJsonT,
) => <String, dynamic>{
  'items': instance.items.map(toJsonT).toList(),
  'total': instance.total,
  'page': instance.page,
  'has_more': instance.hasMore,
};
