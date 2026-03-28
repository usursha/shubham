import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';
part 'filter_models.g.dart';

class FilterModel {
  final String label;
  final int? count;
  final Widget widget;

  FilterModel({required this.label, this.count, required this.widget});
}

@JsonSerializable(converters: [NumConverter()])
class MinMaxValues {
  @JsonKey(name: "minAchieved")
  final num minAchieved;
  @JsonKey(name: "maxAchieved")
  final num maxAchieved;

  MinMaxValues({
    required this.minAchieved,
    required this.maxAchieved,
  });

  MinMaxValues copyWith({
    num? minAchieved,
    num? maxAchieved,
  }) =>
      MinMaxValues(
        minAchieved: minAchieved ?? this.minAchieved,
        maxAchieved: maxAchieved ?? this.maxAchieved,
      );

  factory MinMaxValues.fromJson(Map<String, dynamic> json) => _$MinMaxValuesFromJson(json);

  Map<String, dynamic> toJson() => _$MinMaxValuesToJson(this);
}

@JsonSerializable(converters: [StringConverter(), NumConverter()])
class SortingData {
  @JsonKey(name: "sortId")
  final num sortId;
  @JsonKey(name: "filterData")
  final String filterData;

  SortingData({
    required this.sortId,
    required this.filterData,
  });

  SortingData copyWith({
    num? sortId,
    String? filterData,
  }) =>
      SortingData(
        sortId: sortId ?? this.sortId,
        filterData: filterData ?? this.filterData,
      );

  factory SortingData.fromJson(Map<String, dynamic> json) => _$SortingDataFromJson(json);

  Map<String, dynamic> toJson() => _$SortingDataToJson(this);
}

class RadioButtonData<T> {
  final T value;
  final String filterData;
  final int count;

  RadioButtonData({
    required this.value,
    required this.filterData,
    this.count = 0,
  });

  RadioButtonData copyWith({
    num? sortId,
    String? filterData,
    int? count,
  }) =>
      RadioButtonData(
        value: sortId ?? this.value,
        filterData: filterData ?? this.filterData,
        count: count ?? this.count,
      );
}

@JsonSerializable(converters: [StringConverter()])
class CheckboxData {
  @JsonKey(name: "isChecked", defaultValue: false)
  bool isChecked;
  @JsonKey(name: "label")
  final String label;
  @JsonKey(name: "count")
  final int count;

  CheckboxData({
    required this.isChecked,
    required this.label,
    this.count = -1,
  });

  CheckboxData copyWith({
    bool? isChecked,
    String? label,
    int? count,
  }) =>
      CheckboxData(
        isChecked: isChecked ?? this.isChecked,
        label: label ?? this.label,
        count: count ?? this.count,
      );

  factory CheckboxData.fromJson(Map<String, dynamic> json) => _$CheckboxDataFromJson(json);

  Map<String, dynamic> toJson() => _$CheckboxDataToJson(this);
}

class CheckboxData2 {
  final String label;
  final bool isChecked;
  final int count;

  CheckboxData2({
    required this.label,
    required this.isChecked,
    this.count = 0,
  });

  CheckboxData2 copyWith({
    String? label,
    bool? isChecked,
    int? count,
  }) =>
      CheckboxData2(
        label: label ?? this.label,
        isChecked: isChecked ?? this.isChecked,
        count: count ?? this.count,
      );
}
