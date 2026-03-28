// To parse this JSON data, do
//
//     final dateRangeMappedAtmResponseModel = dateRangeMappedAtmResponseModelFromJson(jsonString);

import 'dart:convert';

DateRangeMappedAtmResponseModel dateRangeMappedAtmResponseModelFromJson(String str) => DateRangeMappedAtmResponseModel.fromJson(json.decode(str));

String dateRangeMappedAtmResponseModelToJson(DateRangeMappedAtmResponseModel data) => json.encode(data.toJson());

class DateRangeMappedAtmResponseModel {
  String ceName;
  String ceProfile;
  String ceId;
  String dateRange;
  String address;
  int totalAtm;
  int mappedAtm;
  String mappedAtmPercentage;

  DateRangeMappedAtmResponseModel({
    required this.ceName,
    required this.ceProfile,
    required this.ceId,
    required this.dateRange,
    required this.address,
    required this.totalAtm,
    required this.mappedAtm,
    required this.mappedAtmPercentage,
  });

  factory DateRangeMappedAtmResponseModel.fromJson(Map<String, dynamic> json) => DateRangeMappedAtmResponseModel(
    ceName: json["ce_name"],
    ceProfile: json["ce_profile"],
    ceId: json["ce_id"],
    dateRange: json["date_range"],
    address: json["address"],
    totalAtm: json["total_atm"],
    mappedAtm: json["mapped_atm"],
    mappedAtmPercentage: json["mapped_atm_percentage"],
  );

  Map<String, dynamic> toJson() => {
    "ce_name": ceName,
    "ce_profile": ceProfile,
    "ce_id": ceId,
    "date_range": dateRange,
    "address": address,
    "total_atm": totalAtm,
    "mapped_atm": mappedAtm,
    "mapped_atm_percentage": mappedAtmPercentage,
  };
}
