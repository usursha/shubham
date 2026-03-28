// To parse this JSON data, do
//
//     final cePermanentMappingDataRequestModel = cePermanentMappingDataRequestModelFromJson(jsonString);

import 'dart:convert';

CePermanentMappingDataRequestModel cePermanentMappingDataRequestModelFromJson(String str) =>
    CePermanentMappingDataRequestModel.fromJson(json.decode(str));

String cePermanentMappingDataRequestModelToJson(CePermanentMappingDataRequestModel data) => json.encode(data.toJson());

class CePermanentMappingDataRequestModel {
  String ceId;

  CePermanentMappingDataRequestModel({
    required this.ceId,
  });

  factory CePermanentMappingDataRequestModel.fromJson(Map<String, dynamic> json) => CePermanentMappingDataRequestModel(
        ceId: json["ce_id"],
      );

  Map<String, dynamic> toJson() => {
        "ce_id": ceId,
      };
}
