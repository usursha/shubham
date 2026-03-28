// To parse this JSON data, do
//
//     final targetMtdAssignedAtmResponse = targetMtdAssignedAtmResponseFromJson(jsonString);

import 'dart:convert';

List<TargetMtdAssignedAtmResponse> targetMtdAssignedAtmResponseFromJson(
        dynamic str) =>
    List<TargetMtdAssignedAtmResponse>.from(
        str.map((x) => TargetMtdAssignedAtmResponse.fromJson(x)));

String targetMtdAssignedAtmResponseToJson(
        List<TargetMtdAssignedAtmResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TargetMtdAssignedAtmResponse {
  String? atmId;
  String? location;
  String? customer;
  String? atmCategory;
  int? mtdPerformancePer;
  int? uptimeTrendPer;
  int? transactionTrendPer;

  TargetMtdAssignedAtmResponse({
    this.atmId,
    this.location,
    this.customer,
    this.atmCategory,
    this.mtdPerformancePer,
    this.uptimeTrendPer,
    this.transactionTrendPer,
  });

  factory TargetMtdAssignedAtmResponse.fromJson(Map<String, dynamic> json) =>
      TargetMtdAssignedAtmResponse(
        atmId: json["atmId"],
        location: json["location"],
        customer: json["customer"],
        atmCategory: json["atmCategory"],
        mtdPerformancePer: json["mtdPerformancePer"],
        uptimeTrendPer: json["uptimeTrendPer"],
        transactionTrendPer: json["transactionTrendPer"],
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "location": location,
        "customer": customer,
        "atmCategory": atmCategory,
        "mtdPerformancePer": mtdPerformancePer,
        "uptimeTrendPer": uptimeTrendPer,
        "transactionTrendPer": transactionTrendPer,
      };
}
