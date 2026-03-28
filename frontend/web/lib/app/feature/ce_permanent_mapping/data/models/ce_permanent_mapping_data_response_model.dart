// To parse this JSON data, do
//
//     final cePermanentMappingDataResponseModel = cePermanentMappingDataResponseModelFromJson(jsonString);

import 'dart:convert';

List<CePermanentMappingDataResponseModel> cePermanentMappingDataResponseModelFromJson(String str) =>
    List<CePermanentMappingDataResponseModel>.from(json.decode(str).map((x) => CePermanentMappingDataResponseModel.fromJson(x)));

String cePermanentMappingDataResponseModelToJson(List<CePermanentMappingDataResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CePermanentMappingDataResponseModel {
  String atmId;
  String bankName;
  String address;
  String assignedCe;
  String ceId;
  String distFromBase;
  String status;
  String city;

  CePermanentMappingDataResponseModel({
    required this.atmId,
    required this.bankName,
    required this.address,
    required this.assignedCe,
    required this.ceId,
    required this.distFromBase,
    required this.status,
    required this.city,
  });

  factory CePermanentMappingDataResponseModel.fromJson(Map<String, dynamic> json) => CePermanentMappingDataResponseModel(
        atmId: json["atm_id"] ?? "",
        bankName: json["bank_name"] ?? "",
        address: json["address"] ?? "",
        assignedCe: json["assigned_ce"] ?? "",
        ceId: json["ceId"] ?? "",
        distFromBase: json["dist_from_base"] ?? "",
        status: json["status"] ?? "",
        city: json["city"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "atm_id": atmId,
        "bank_name": bankName,
        "address": address,
        "assigned_ce": assignedCe,
        "ceId": ceId,
        "dist_from_base": distFromBase,
        "status": status,
        "city": city,
      };
}
