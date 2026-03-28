// To parse this JSON data, do
//
//     final assignAtmFilterResponseModel = assignAtmFilterResponseModelFromJson(jsonString);

import 'dart:convert';

AssignAtmFilterResponseModel assignAtmFilterResponseModelFromJson(String str) => AssignAtmFilterResponseModel.fromJson(json.decode(str));

String assignAtmFilterResponseModelToJson(AssignAtmFilterResponseModel data) => json.encode(data.toJson());

class AssignAtmFilterResponseModel {
  List<GradeFilter> gradeFilter;
  List<TrendFilter> transactionTrendFilter;
  List<BankFilter> bankFilters;
  List<LocationFilter> locationFilters;
  List<TrendFilter> uptimetrendFilter;

  AssignAtmFilterResponseModel({
    required this.gradeFilter,
    required this.transactionTrendFilter,
    required this.bankFilters,
    required this.locationFilters,
    required this.uptimetrendFilter,
  });

  factory AssignAtmFilterResponseModel.fromJson(Map<String, dynamic> json) => AssignAtmFilterResponseModel(
    gradeFilter: List<GradeFilter>.from(json["gradeFilter"].map((x) => GradeFilter.fromJson(x))),
    transactionTrendFilter: List<TrendFilter>.from(json["transactionTrendFilter"].map((x) => TrendFilter.fromJson(x))),
    bankFilters: List<BankFilter>.from(json["bankFilters"].map((x) => BankFilter.fromJson(x))),
    locationFilters: List<LocationFilter>.from(json["locationFilters"].map((x) => LocationFilter.fromJson(x))),
    uptimetrendFilter: List<TrendFilter>.from(json["uptimetrendFilter"].map((x) => TrendFilter.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "gradeFilter": List<dynamic>.from(gradeFilter.map((x) => x.toJson())),
    "transactionTrendFilter": List<dynamic>.from(transactionTrendFilter.map((x) => x.toJson())),
    "bankFilters": List<dynamic>.from(bankFilters.map((x) => x.toJson())),
    "locationFilters": List<dynamic>.from(locationFilters.map((x) => x.toJson())),
    "uptimetrendFilter": List<dynamic>.from(uptimetrendFilter.map((x) => x.toJson())),
  };
}

class BankFilter {
  String bank;

  BankFilter({
    required this.bank,
  });

  factory BankFilter.fromJson(Map<String, dynamic> json) => BankFilter(
    bank: json["bank"],
  );

  Map<String, dynamic> toJson() => {
    "bank": bank,
  };
}

class GradeFilter {
  String grade;

  GradeFilter({
    required this.grade,
  });

  factory GradeFilter.fromJson(Map<String, dynamic> json) => GradeFilter(
    grade: json["grade"],
  );

  Map<String, dynamic> toJson() => {
    "grade": grade,
  };
}

class LocationFilter {
  String siteName;

  LocationFilter({
    required this.siteName,
  });

  factory LocationFilter.fromJson(Map<String, dynamic> json) => LocationFilter(
    siteName: json["siteName"],
  );

  Map<String, dynamic> toJson() => {
    "siteName": siteName,
  };
}

class TrendFilter {
  String value;
  int min;
  int max;

  TrendFilter({
    required this.value,
    required this.min,
    required this.max,
  });

  factory TrendFilter.fromJson(Map<String, dynamic> json) => TrendFilter(
    value: json["value"],
    min: json["min"],
    max: json["max"],
  );

  Map<String, dynamic> toJson() => {
    "value": value,
    "min": min,
    "max": max,
  };
}
