// To parse this JSON data, do
//
//     final ceWiseExportRequestModel = ceWiseExportRequestModelFromJson(jsonString);

import 'dart:convert';

CeWiseExportRequestModel ceWiseExportRequestModelFromJson(String str) =>
    CeWiseExportRequestModel.fromJson(json.decode(str));

String ceWiseExportRequestModelToJson(CeWiseExportRequestModel data) => json.encode(data.toJson());

class CeWiseExportRequestModel {
  String startDate;
  String endDate;

  CeWiseExportRequestModel({
    required this.startDate,
    required this.endDate,
  });

  factory CeWiseExportRequestModel.fromJson(Map<String, dynamic> json) => CeWiseExportRequestModel(
        startDate: json["startDate"],
        endDate: json["endDate"],
      );

  Map<String, dynamic> toJson() => {
        "startDate": startDate,
        "endDate": endDate,
      };
}
