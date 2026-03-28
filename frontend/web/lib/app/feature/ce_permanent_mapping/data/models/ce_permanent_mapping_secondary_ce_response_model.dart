// To parse this JSON data, do
//
//     final cePermanentMappingSecondaryCeResponseModel = cePermanentMappingSecondaryCeResponseModelFromJson(jsonString);

import 'dart:convert';

List<CePermanentMappingSecondaryCeResponseModel> cePermanentMappingSecondaryCeResponseModelFromJson(String str) =>
    List<CePermanentMappingSecondaryCeResponseModel>.from(json.decode(str).map((x) => CePermanentMappingSecondaryCeResponseModel.fromJson(x)));

String cePermanentMappingSecondaryCeResponseModelToJson(List<CePermanentMappingSecondaryCeResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CePermanentMappingSecondaryCeResponseModel {
  String ceFullName;
  String ceProfile;
  String ceId;
  String ceUserId;
  String employeeId;
  String address;
  String city;
  int assignedAtm;
  int mappedAtm;
  int remainingAtm;
  String atmDistance;

  CePermanentMappingSecondaryCeResponseModel({
    required this.ceFullName,
    required this.ceProfile,
    required this.ceId,
    required this.employeeId,
    required this.ceUserId,
    required this.address,
    required this.city,
    required this.assignedAtm,
    required this.mappedAtm,
    required this.remainingAtm,
    required this.atmDistance,
  });

  factory CePermanentMappingSecondaryCeResponseModel.fromJson(Map<String, dynamic> json) => CePermanentMappingSecondaryCeResponseModel(
        ceFullName: json["ce_full_name"] ?? "",
        ceProfile: json["ce_profile"] ?? "",
        ceId: json["ce_id"] ?? "",
        ceUserId: json["ce_user_id"] ?? "",
        employeeId: json["employee_id"] ?? "",
        address: json["address"] ?? "",
        city: json["city"] ?? "",
        assignedAtm: json["assigned_atm"] ?? 0,
        mappedAtm: json["mapped_atm"] ?? 0,
        remainingAtm: json["remaining_atm"] ?? 0,
        atmDistance: json["atm_distance"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "ce_full_name": ceFullName,
        "ce_profile": ceProfile,
        "employee_id": employeeId,
        "ce_id": ceId,
        "ce_user_id": ceUserId,
        "address": address,
        "city": city,
        "assigned_atm": assignedAtm,
        "mapped_atm": mappedAtm,
        "remaining_atm": remainingAtm,
        "atm_distance": atmDistance,
      };
}
