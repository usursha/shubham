// To parse this JSON data, do
//
//     final absentRequestLeaveTypeResponseModel = absentRequestLeaveTypeResponseModelFromJson(jsonString);

import 'dart:convert';

List<AbsentRequestLeaveTypeResponseModel> absentRequestLeaveTypeResponseModelFromJson(String str) =>
    List<AbsentRequestLeaveTypeResponseModel>.from(json.decode(str).map((x) => AbsentRequestLeaveTypeResponseModel.fromJson(x)));

String absentRequestLeaveTypeResponseModelToJson(List<AbsentRequestLeaveTypeResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AbsentRequestLeaveTypeResponseModel {
  int srno;
  String name;
  bool active;

  AbsentRequestLeaveTypeResponseModel({
    required this.srno,
    required this.name,
    required this.active,
  });

  factory AbsentRequestLeaveTypeResponseModel.fromJson(Map<String, dynamic> json) => AbsentRequestLeaveTypeResponseModel(
        srno: json["srno"] ?? 0,
        name: json["name"] ?? "",
        active: json["active"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "name": name,
        "active": active,
      };
}
