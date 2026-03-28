// To parse this JSON data, do
//
//     final cePermanentMappingSecondaryCeRequestModel = cePermanentMappingSecondaryCeRequestModelFromJson(jsonString);

import 'dart:convert';

CePermanentMappingSecondaryCeRequestModel cePermanentMappingSecondaryCeRequestModelFromJson(String str) =>
    CePermanentMappingSecondaryCeRequestModel.fromJson(json.decode(str));

String cePermanentMappingSecondaryCeRequestModelToJson(CePermanentMappingSecondaryCeRequestModel data) => json.encode(data.toJson());

class CePermanentMappingSecondaryCeRequestModel {
  String primaryCeName;
  String atmId;

  CePermanentMappingSecondaryCeRequestModel({
    required this.primaryCeName,
    required this.atmId,
  });

  factory CePermanentMappingSecondaryCeRequestModel.fromJson(Map<String, dynamic> json) => CePermanentMappingSecondaryCeRequestModel(
        primaryCeName: json["primary_ce_name"] ?? "",
        atmId: json["atmId"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "primary_ce_name": primaryCeName,
        "atmId": atmId,
      };
}
