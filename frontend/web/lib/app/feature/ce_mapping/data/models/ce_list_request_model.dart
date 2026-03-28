// To parse this JSON data, do
//
//     final ceListRequestModel = ceListRequestModelFromJson(jsonString);

import 'dart:convert';

CeListRequestModel ceListRequestModelFromJson(String str) =>
    CeListRequestModel.fromJson(json.decode(str));

String ceListRequestModelToJson(CeListRequestModel data) =>
    json.encode(data.toJson());

class CeListRequestModel {
  String cmUserId;

  CeListRequestModel({
    required this.cmUserId,
  });

  factory CeListRequestModel.fromJson(Map<String, dynamic> json) =>
      CeListRequestModel(
        cmUserId: json["cmUserId"],
      );

  Map<String, dynamic> toJson() => {
        "cmUserId": cmUserId,
      };
}
