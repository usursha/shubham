// To parse this JSON data, do
//
//     final absentRequestAbsentSlotResponseModel = absentRequestAbsentSlotResponseModelFromJson(jsonString);

import 'dart:convert';

List<AbsentRequestAbsentSlotResponseModel> absentRequestAbsentSlotResponseModelFromJson(String str) =>
    List<AbsentRequestAbsentSlotResponseModel>.from(json.decode(str).map((x) => AbsentRequestAbsentSlotResponseModel.fromJson(x)));

String absentRequestAbsentSlotResponseModelToJson(List<AbsentRequestAbsentSlotResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AbsentRequestAbsentSlotResponseModel {
  int srno;
  String name;
  String? startTime;
  String? endTime;
  bool active;

  AbsentRequestAbsentSlotResponseModel({
    required this.srno,
    required this.name,
    required this.startTime,
    required this.endTime,
    required this.active,
  });

  factory AbsentRequestAbsentSlotResponseModel.fromJson(Map<String, dynamic> json) => AbsentRequestAbsentSlotResponseModel(
        srno: json["srno"] ?? 0,
        name: json["name"] ?? "",
        startTime: json["startTime"] ?? "",
        endTime: json["endTime"] ?? "",
        active: json["active"] ?? false,
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "name": name,
        "startTime": startTime,
        "endTime": endTime,
        "active": active,
      };
}
