import 'package:meta/meta.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'dart:convert';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'atm_report_filter_model.g.dart';

@JsonSerializable()
class AtmReportFilterModel {
  @JsonKey(name: "uptimeRanges")
  final List<UptimeRange> uptimeRanges;
  @JsonKey(name: "status")
  final List<Status> status;
  @JsonKey(name: "atmid")
  final List<Atmid> atmid;
  @JsonKey(name: "bank")
  final List<Bank> bank;
  @JsonKey(name: "sitetype")
  final List<Sitetype> sitetype;
  @JsonKey(name: "city")
  final List<City> city;
  @JsonKey(name: "sortbyfield")
  final List<String> sortbyfield;
  @JsonKey(name: "psid")
  final List<Atmid> psid;

  AtmReportFilterModel({
    required this.uptimeRanges,
    required this.status,
    required this.atmid,
    required this.bank,
    required this.sitetype,
    required this.city,
    required this.sortbyfield,
    required this.psid,
  });

  factory AtmReportFilterModel.fromJson(Map<String, dynamic> json) => _$AtmReportFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$AtmReportFilterModelToJson(this);
}

@JsonSerializable(converters: [StringConverter()])
class Atmid {
  @JsonKey(name: "atmid")
  final String atmid;

  Atmid({
    required this.atmid,
  });

  factory Atmid.fromJson(Map<String, dynamic> json) => _$AtmidFromJson(json);

  Map<String, dynamic> toJson() => _$AtmidToJson(this);
}

@JsonSerializable(converters: [StringConverter()])
class Bank {
  @JsonKey(name: "bank")
  final String bank;

  Bank({
    required this.bank,
  });

  factory Bank.fromJson(Map<String, dynamic> json) => _$BankFromJson(json);

  Map<String, dynamic> toJson() => _$BankToJson(this);
}

@JsonSerializable(converters: [StringConverter()])
class City {
  @JsonKey(name: "city")
  final String city;

  City({
    required this.city,
  });

  factory City.fromJson(Map<String, dynamic> json) => _$CityFromJson(json);

  Map<String, dynamic> toJson() => _$CityToJson(this);
}

@JsonSerializable(converters: [StringConverter()])
class Sitetype {
  @JsonKey(name: "sitetype")
  final String sitetype;

  Sitetype({
    required this.sitetype,
  });

  factory Sitetype.fromJson(Map<String, dynamic> json) => _$SitetypeFromJson(json);

  Map<String, dynamic> toJson() => _$SitetypeToJson(this);
}

@JsonSerializable(converters: [StringConverter()])
class Status {
  @JsonKey(name: "status")
  final String status;

  Status({
    required this.status,
  });

  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);

  Map<String, dynamic> toJson() => _$StatusToJson(this);
}

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class UptimeRange {
  @JsonKey(name: "id")
  final int id;
  @JsonKey(name: "name")
  final String name;
  @JsonKey(name: "range")
  final String range;

  UptimeRange({
    required this.id,
    required this.name,
    required this.range,
  });

  factory UptimeRange.fromJson(Map<String, dynamic> json) => _$UptimeRangeFromJson(json);

  Map<String, dynamic> toJson() => _$UptimeRangeToJson(this);
}
