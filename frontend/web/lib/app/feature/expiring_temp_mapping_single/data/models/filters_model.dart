import 'package:json_annotation/json_annotation.dart';

part 'filters_model.g.dart';

@JsonSerializable()
class FiltersModel {
  @JsonKey(name: "leaveDateRangeFilters")
  final List<FilterItem> leaveDateRangeFilters;

  @JsonKey(name: "cityFilters")
  final List<FilterItem> cityFilters;

  @JsonKey(name: "areaFilters")
  final List<FilterItem> areaFilters;

  FiltersModel({
    required this.leaveDateRangeFilters,
    required this.cityFilters,
    required this.areaFilters,
  });

  factory FiltersModel.fromJson(Map<String, dynamic> json) => _$FiltersModelFromJson(json);

  Map<String, dynamic> toJson() => _$FiltersModelToJson(this);
}

@JsonSerializable()
class FilterItem {
  final int id;
  final String name;
  final int count;

  FilterItem({
    required this.id,
    required this.name,
    required this.count,
  });

  factory FilterItem.fromJson(Map<String, dynamic> json) => _$FilterItemFromJson(json);

  Map<String, dynamic> toJson() => _$FilterItemToJson(this);
}
