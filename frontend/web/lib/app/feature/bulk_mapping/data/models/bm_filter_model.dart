import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'bm_filter_model.g.dart';

@JsonSerializable()
class BmFilterModel {
  @JsonKey(name: "bankCounts")
  final List<BankCount> bankCounts;
  @JsonKey(name: "cityCounts")
  final List<CityCount> cityCounts;

  BmFilterModel({
    required this.bankCounts,
    required this.cityCounts,
  });

  factory BmFilterModel.fromJson(Map<String, dynamic> json) => _$BmFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$BmFilterModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class BankCount {
  @JsonKey(name: "bankName")
  final String bankName;
  @JsonKey(name: "count")
  final int count;

  BankCount({
    required this.bankName,
    required this.count,
  });

  factory BankCount.fromJson(Map<String, dynamic> json) => _$BankCountFromJson(json);

  Map<String, dynamic> toJson() => _$BankCountToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class CityCount {
  @JsonKey(name: "cityName")
  final String cityName;
  @JsonKey(name: "count")
  final int count;

  CityCount({
    required this.cityName,
    required this.count,
  });

  factory CityCount.fromJson(Map<String, dynamic> json) => _$CityCountFromJson(json);

  Map<String, dynamic> toJson() => _$CityCountToJson(this);
}
