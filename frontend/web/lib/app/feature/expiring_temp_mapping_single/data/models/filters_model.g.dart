// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filters_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FiltersModel _$FiltersModelFromJson(Map<String, dynamic> json) => FiltersModel(
      leaveDateRangeFilters: (json['leaveDateRangeFilters'] as List<dynamic>)
          .map((e) => FilterItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      cityFilters: (json['cityFilters'] as List<dynamic>)
          .map((e) => FilterItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      areaFilters: (json['areaFilters'] as List<dynamic>)
          .map((e) => FilterItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FiltersModelToJson(FiltersModel instance) =>
    <String, dynamic>{
      'leaveDateRangeFilters': instance.leaveDateRangeFilters,
      'cityFilters': instance.cityFilters,
      'areaFilters': instance.areaFilters,
    };

FilterItem _$FilterItemFromJson(Map<String, dynamic> json) => FilterItem(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$FilterItemToJson(FilterItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'count': instance.count,
    };
