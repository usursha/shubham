// To parse this JSON data, do
//
//     final taskSummeryFilterResponseModel = taskSummeryFilterResponseModelFromJson(jsonString);

import 'dart:convert';

TaskSummeryFilterResponseModel taskSummeryFilterResponseModelFromJson(String str) => TaskSummeryFilterResponseModel.fromJson(json.decode(str));

String taskSummeryFilterResponseModelToJson(TaskSummeryFilterResponseModel data) => json.encode(data.toJson());

class TaskSummeryFilterResponseModel {
  List<AtmFilter> atmFilters;
  List<BankFilter> bankFilters;
  List<SiteNameFilter> siteNameFilters;
  List<VendorFilter> vendorFilters;
  List<OwnerFilter> ownerFilters;
  List<ErrorType> errorType;
  List<DownTime> downTime;
  dynamic color;

  TaskSummeryFilterResponseModel({
    required this.atmFilters,
    required this.bankFilters,
    required this.siteNameFilters,
    required this.vendorFilters,
    required this.ownerFilters,
    required this.errorType,
    required this.downTime,
    required this.color,
  });

  factory TaskSummeryFilterResponseModel.fromJson(Map<String, dynamic> json) => TaskSummeryFilterResponseModel(
    atmFilters: List<AtmFilter>.from(json["atmFilters"].map((x) => AtmFilter.fromJson(x))),
    bankFilters: List<BankFilter>.from(json["bankFilters"].map((x) => BankFilter.fromJson(x))),
    siteNameFilters: List<SiteNameFilter>.from(json["siteNameFilters"].map((x) => SiteNameFilter.fromJson(x))),
    vendorFilters: List<VendorFilter>.from(json["vendorFilters"].map((x) => VendorFilter.fromJson(x))),
    ownerFilters: List<OwnerFilter>.from(json["ownerFilters"].map((x) => OwnerFilter.fromJson(x))),
    errorType: List<ErrorType>.from(json["errorType"].map((x) => ErrorType.fromJson(x))),
    downTime: List<DownTime>.from(json["downTime"].map((x) => DownTime.fromJson(x))),
    color: json["color"],
  );

  Map<String, dynamic> toJson() => {
    "atmFilters": List<dynamic>.from(atmFilters.map((x) => x.toJson())),
    "bankFilters": List<dynamic>.from(bankFilters.map((x) => x.toJson())),
    "siteNameFilters": List<dynamic>.from(siteNameFilters.map((x) => x.toJson())),
    "vendorFilters": List<dynamic>.from(vendorFilters.map((x) => x.toJson())),
    "ownerFilters": List<dynamic>.from(ownerFilters.map((x) => x.toJson())),
    "errorType": List<dynamic>.from(errorType.map((x) => x.toJson())),
    "downTime": List<dynamic>.from(downTime.map((x) => x.toJson())),
    "color": color,
  };
}

class AtmFilter {
  String atmid;

  AtmFilter({
    required this.atmid,
  });

  factory AtmFilter.fromJson(Map<String, dynamic> json) => AtmFilter(
    atmid: json["atmid"],
  );

  Map<String, dynamic> toJson() => {
    "atmid": atmid,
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

class DownTime {
  String downTime;
  int min;
  int max;

  DownTime({
    required this.downTime,
    required this.min,
    required this.max,
  });

  factory DownTime.fromJson(Map<String, dynamic> json) => DownTime(
    downTime: json["downTime"],
    min: json["min"],
    max: json["max"],
  );

  Map<String, dynamic> toJson() => {
    "downTime": downTime,
    "min": min,
    "max": max,
  };
}

class ErrorType {
  String errorTypeCategory;

  ErrorType({
    required this.errorTypeCategory,
  });

  factory ErrorType.fromJson(Map<String, dynamic> json) => ErrorType(
    errorTypeCategory: json["ErrorTypeCategory"],
  );

  Map<String, dynamic> toJson() => {
    "ErrorTypeCategory": errorTypeCategory,
  };
}

class OwnerFilter {
  String owner;

  OwnerFilter({
    required this.owner,
  });

  factory OwnerFilter.fromJson(Map<String, dynamic> json) => OwnerFilter(
    owner: json["owner"],
  );

  Map<String, dynamic> toJson() => {
    "owner": owner,
  };
}

class SiteNameFilter {
  String siteName;

  SiteNameFilter({
    required this.siteName,
  });

  factory SiteNameFilter.fromJson(Map<String, dynamic> json) => SiteNameFilter(
    siteName: json["siteName"],
  );

  Map<String, dynamic> toJson() => {
    "siteName": siteName,
  };
}

class VendorFilter {
  String vendor;

  VendorFilter({
    required this.vendor,
  });

  factory VendorFilter.fromJson(Map<String, dynamic> json) => VendorFilter(
    vendor: json["vendor"],
  );

  Map<String, dynamic> toJson() => {
    "vendor": vendor,
  };
}

class TaskSummeryFilterModel {
  String name;
  int min;
  int max;
  TaskSummeryFilterModel({required this.name, required this.min, required this.max});
}