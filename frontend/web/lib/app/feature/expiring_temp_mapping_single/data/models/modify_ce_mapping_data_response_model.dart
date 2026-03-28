// To parse this JSON data, do
//
//     final modifyCeMappingDataResponseModel = modifyCeMappingDataResponseModelFromJson(jsonString);

import 'dart:convert';

List<ModifyCeMappingDataResponseModel> modifyCeMappingDataResponseModelFromJson(String str) =>
    List<ModifyCeMappingDataResponseModel>.from(json.decode(str).map((x) => ModifyCeMappingDataResponseModel.fromJson(x)));

String modifyCeMappingDataResponseModelToJson(List<ModifyCeMappingDataResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ModifyCeMappingDataResponseModel {
  dynamic id;
  String atmCode;
  String bankName;
  String address;
  String city;
  String distFromBase;
  String tempCeId;
  String tempCeFullName;
  String status;
  String ceId;

  ModifyCeMappingDataResponseModel({
    required this.id,
    required this.atmCode,
    required this.bankName,
    required this.address,
    required this.city,
    required this.distFromBase,
    required this.tempCeId,
    required this.tempCeFullName,
    required this.status,
    required this.ceId,
  });

  factory ModifyCeMappingDataResponseModel.fromJson(Map<String, dynamic> json) => ModifyCeMappingDataResponseModel(
        id: json["id"] ?? "",
        atmCode: json["atm_code"] ?? "",
        bankName: json["bankName"] ?? "",
        address: json["address"] ?? "",
        city: json["city"] ?? "",
        distFromBase: json["dist_from_base"] ?? "",
        tempCeId: json["temp_ce_id"] ?? "",
        tempCeFullName: json["temp_ce_fullName"] ?? "",
        status: json["status"] ?? "0",
        ceId: json["ceId"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "atm_code": atmCode,
        "bankName": bankName,
        "address": address,
        "city": city,
        "dist_from_base": distFromBase,
        "temp_ce_id": tempCeId,
        "temp_ce_fullName": tempCeFullName,
        "status": status,
        "ceId": ceId,
      };
}
