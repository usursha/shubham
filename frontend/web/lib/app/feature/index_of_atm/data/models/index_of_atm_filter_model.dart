// To parse this JSON data, do
//
//     final indexOfAtmFilterModel = indexOfAtmFilterModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'dart:convert';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'index_of_atm_filter_model.g.dart';

IndexOfAtmFilterModel indexOfAtmFilterModelFromJson(String str) => IndexOfAtmFilterModel.fromJson(json.decode(str));

String indexOfAtmFilterModelToJson(IndexOfAtmFilterModel data) => json.encode(data.toJson());

@JsonSerializable()
class IndexOfAtmFilterModel {
  @JsonKey(name: "sortIndexOfAtmFilters")
  List<SortIndexOfAtmFilter> sortIndexOfAtmFilters;
  @JsonKey(name: "bankIndexOfAtmFilters")
  List<BankIndexOfAtmFilter> bankIndexOfAtmFilters;
  @JsonKey(name: "gradeIndexOfAtmFilters")
  List<GradeIndexOfAtmFilter> gradeIndexOfAtmFilters;
  @JsonKey(name: "atmStatusIndexOfAtmFilters")
  List<AtmStatusIndexOfAtmFilter> atmStatusIndexOfAtmFilters;
  @JsonKey(name: "uptimeStatusIndexOfAtmFilter")
  List<UptimeStatusIndexOfAtmFilter> uptimeStatusIndexOfAtmFilter;

  IndexOfAtmFilterModel({
    required this.sortIndexOfAtmFilters,
    required this.bankIndexOfAtmFilters,
    required this.gradeIndexOfAtmFilters,
    required this.atmStatusIndexOfAtmFilters,
    required this.uptimeStatusIndexOfAtmFilter,
  });

  factory IndexOfAtmFilterModel.fromJson(Map<String, dynamic> json) => _$IndexOfAtmFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$IndexOfAtmFilterModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class AtmStatusIndexOfAtmFilter {
  @JsonKey(name: "machinStatus")
  String machinStatus;
  @JsonKey(name: "atmCount")
  int atmCount;

  AtmStatusIndexOfAtmFilter({
    required this.machinStatus,
    required this.atmCount,
  });

  factory AtmStatusIndexOfAtmFilter.fromJson(Map<String, dynamic> json) => _$AtmStatusIndexOfAtmFilterFromJson(json);

  Map<String, dynamic> toJson() => _$AtmStatusIndexOfAtmFilterToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class BankIndexOfAtmFilter {
  @JsonKey(name: "bank")
  String bank;
  @JsonKey(name: "atmCount")
  int atmCount;

  BankIndexOfAtmFilter({
    required this.bank,
    required this.atmCount,
  });

  factory BankIndexOfAtmFilter.fromJson(Map<String, dynamic> json) => _$BankIndexOfAtmFilterFromJson(json);

  Map<String, dynamic> toJson() => _$BankIndexOfAtmFilterToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class GradeIndexOfAtmFilter {
  @JsonKey(name: "srNo")
  int srNo;
  @JsonKey(name: "grade")
  String grade;
  @JsonKey(name: "atmCount")
  int atmCount;

  GradeIndexOfAtmFilter({
    required this.srNo,
    required this.grade,
    required this.atmCount,
  });

  factory GradeIndexOfAtmFilter.fromJson(Map<String, dynamic> json) => _$GradeIndexOfAtmFilterFromJson(json);

  Map<String, dynamic> toJson() => _$GradeIndexOfAtmFilterToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class SortIndexOfAtmFilter {
  @JsonKey(name: "sortId")
  int sortId;
  @JsonKey(name: "sortName")
  String sortName;

  SortIndexOfAtmFilter({
    required this.sortId,
    required this.sortName,
  });

  factory SortIndexOfAtmFilter.fromJson(Map<String, dynamic> json) => _$SortIndexOfAtmFilterFromJson(json);

  Map<String, dynamic> toJson() => _$SortIndexOfAtmFilterToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class UptimeStatusIndexOfAtmFilter {
  @JsonKey(name: "sr_no")
  int srNo;
  @JsonKey(name: "uptimeStatus")
  String uptimeStatus;
  @JsonKey(name: "atmCount")
  int atmCount;

  UptimeStatusIndexOfAtmFilter({
    required this.srNo,
    required this.uptimeStatus,
    required this.atmCount,
  });

  factory UptimeStatusIndexOfAtmFilter.fromJson(Map<String, dynamic> json) =>
      _$UptimeStatusIndexOfAtmFilterFromJson(json);

  Map<String, dynamic> toJson() => _$UptimeStatusIndexOfAtmFilterToJson(this);
}
