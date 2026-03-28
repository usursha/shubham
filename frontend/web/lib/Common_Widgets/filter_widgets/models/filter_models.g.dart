// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MinMaxValues _$MinMaxValuesFromJson(Map<String, dynamic> json) => MinMaxValues(
      minAchieved: const NumConverter().fromJson(json['minAchieved']),
      maxAchieved: const NumConverter().fromJson(json['maxAchieved']),
    );

Map<String, dynamic> _$MinMaxValuesToJson(MinMaxValues instance) =>
    <String, dynamic>{
      'minAchieved': const NumConverter().toJson(instance.minAchieved),
      'maxAchieved': const NumConverter().toJson(instance.maxAchieved),
    };

SortingData _$SortingDataFromJson(Map<String, dynamic> json) => SortingData(
      sortId: const NumConverter().fromJson(json['sortId']),
      filterData: const StringConverter().fromJson(json['filterData']),
    );

Map<String, dynamic> _$SortingDataToJson(SortingData instance) =>
    <String, dynamic>{
      'sortId': const NumConverter().toJson(instance.sortId),
      'filterData': const StringConverter().toJson(instance.filterData),
    };

CheckboxData _$CheckboxDataFromJson(Map<String, dynamic> json) => CheckboxData(
      isChecked: json['isChecked'] as bool? ?? false,
      label: const StringConverter().fromJson(json['label']),
      count: (json['count'] as num?)?.toInt() ?? -1,
    );

Map<String, dynamic> _$CheckboxDataToJson(CheckboxData instance) =>
    <String, dynamic>{
      'isChecked': instance.isChecked,
      'label': const StringConverter().toJson(instance.label),
      'count': instance.count,
    };
