// To parse this JSON data, do
//
//     final absentRequestReasonResponseModel = absentRequestReasonResponseModelFromJson(jsonString);

import 'dart:convert';

List<AbsentRequestReasonResponseModel> absentRequestReasonResponseModelFromJson(String str) =>
    List<AbsentRequestReasonResponseModel>.from(json.decode(str).map((x) => AbsentRequestReasonResponseModel.fromJson(x)));

String absentRequestReasonResponseModelToJson(List<AbsentRequestReasonResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AbsentRequestReasonResponseModel {
  int srno;
  String name;
  bool active;

  AbsentRequestReasonResponseModel({
    required this.srno,
    required this.name,
    required this.active,
  });

  factory AbsentRequestReasonResponseModel.fromJson(Map<String, dynamic> json) => AbsentRequestReasonResponseModel(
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
