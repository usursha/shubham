// To parse this JSON data, do
//
//     final ceWiseReportDataRequestModel = ceWiseReportDataRequestModelFromJson(jsonString);

import 'dart:convert';

CeWiseReportDataRequestModel ceWiseReportDataRequestModelFromJson(String str) =>
    CeWiseReportDataRequestModel.fromJson(json.decode(str));

String ceWiseReportDataRequestModelToJson(CeWiseReportDataRequestModel data) => json.encode(data.toJson());

class CeWiseReportDataRequestModel {
  String startdate;
  String enddate;
  String uptimeAchievedRange;
  String uptimeTargetRange;
  String txnAchievedRange;
  String txnTargetRange;
  String pageNumber;
  String pageSize;
  String searchkey;

  CeWiseReportDataRequestModel({
    required this.startdate,
    required this.enddate,
    required this.uptimeAchievedRange,
    required this.uptimeTargetRange,
    required this.txnAchievedRange,
    required this.txnTargetRange,
    required this.pageNumber,
    required this.pageSize,
    required this.searchkey,
  });

  factory CeWiseReportDataRequestModel.fromJson(Map<String, dynamic> json) => CeWiseReportDataRequestModel(
        startdate: json["startdate"],
        enddate: json["enddate"],
        uptimeAchievedRange: json["uptimeAchievedRange"],
        uptimeTargetRange: json["uptimeTargetRange"],
        txnAchievedRange: json["txnAchievedRange"],
        txnTargetRange: json["txnTargetRange"],
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        searchkey: json["searchkey"],
      );

  Map<String, dynamic> toJson() => {
        "startdate": startdate,
        "enddate": enddate,
        "uptimeAchievedRange": uptimeAchievedRange,
        "uptimeTargetRange": uptimeTargetRange,
        "txnAchievedRange": txnAchievedRange,
        "txnTargetRange": txnTargetRange,
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "searchkey": searchkey,
      };
}
