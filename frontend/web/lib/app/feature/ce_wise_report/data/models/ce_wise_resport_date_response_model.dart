// To parse this JSON data, do
//
//     final ceWiseReportDateResponseModel = ceWiseReportDateResponseModelFromJson(jsonString);

import 'dart:convert';

CeWiseReportDateResponseModel ceWiseReportDateResponseModelFromJson(String str) => CeWiseReportDateResponseModel.fromJson(json.decode(str));

String ceWiseReportDateResponseModelToJson(CeWiseReportDateResponseModel data) => json.encode(data.toJson());

class CeWiseReportDateResponseModel {
  String lastTxnUpdatedDate;
  String mtdUptimeUpdatedDate;

  CeWiseReportDateResponseModel({
    required this.lastTxnUpdatedDate,
    required this.mtdUptimeUpdatedDate,
  });

  factory CeWiseReportDateResponseModel.fromJson(Map<String, dynamic> json) => CeWiseReportDateResponseModel(
    lastTxnUpdatedDate: json["lastTxnUpdatedDate"],
    mtdUptimeUpdatedDate: json["mtdUptimeUpdatedDate"],
  );

  Map<String, dynamic> toJson() => {
    "lastTxnUpdatedDate": lastTxnUpdatedDate,
    "mtdUptimeUpdatedDate": mtdUptimeUpdatedDate,
  };
}
