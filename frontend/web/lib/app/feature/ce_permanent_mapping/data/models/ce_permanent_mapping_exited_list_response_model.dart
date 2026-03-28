// To parse this JSON data, do
//
//     final cePermanentMappingExitedCeListResponseModel = cePermanentMappingExitedCeListResponseModelFromJson(jsonString);

import 'dart:convert';

List<CePermanentMappingExitedCeListResponseModel> cePermanentMappingExitedCeListResponseModelFromJson(String str) =>
    List<CePermanentMappingExitedCeListResponseModel>.from(json.decode(str).map((x) => CePermanentMappingExitedCeListResponseModel.fromJson(x)));

String cePermanentMappingExitedCeListResponseModelToJson(List<CePermanentMappingExitedCeListResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CePermanentMappingExitedCeListResponseModel {
  String ceFullName;
  String ceProfile;
  String ceUserId;
  String ceId;
  String employeeId;
  String exitedDate;
  String address;
  int assignedAtm;
  int mappedAtm;
  String mappedAtmPercentage;
  String leaveId;

  CePermanentMappingExitedCeListResponseModel({
    required this.ceFullName,
    required this.ceProfile,
    required this.ceUserId,
    required this.ceId,
    required this.employeeId,
    required this.exitedDate,
    required this.address,
    required this.assignedAtm,
    required this.mappedAtm,
    required this.mappedAtmPercentage,
    required this.leaveId,
  });

  factory CePermanentMappingExitedCeListResponseModel.fromJson(Map<String, dynamic> json) => CePermanentMappingExitedCeListResponseModel(
        ceFullName: json["ce_full_name"] ?? "",
        ceProfile: json["ce_profile"] ?? "",
        ceUserId: json["ce_user_id"] ?? "",
        ceId: json["ce_id"] ?? "",
        employeeId: json["employee_id"] ?? "",
        exitedDate: json["exited_date"] ?? "",
        address: json["address"] ?? "",
        assignedAtm: json["assigned_atm"] ?? 0,
        mappedAtm: json["mapped_atm"] ?? 0,
        mappedAtmPercentage: json["mapped_atm_percentage"] ?? "",
        leaveId: json["leave_id"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "ce_full_name": ceFullName,
        "ce_profile": ceProfile,
        "ce_user_id": ceUserId,
        "ce_id": ceId,
        "employee_id": employeeId,
        "exited_date": exitedDate,
        "address": address,
        "assigned_atm": assignedAtm,
        "mapped_atm": mappedAtm,
        "mapped_atm_percentage": mappedAtmPercentage,
        "leave_id": leaveId,
      };
}
