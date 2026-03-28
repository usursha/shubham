// To parse this JSON data, do
//
//     final ceWiseReportDataResponseModel = ceWiseReportDataResponseModelFromJson(jsonString);

import 'dart:convert';

CeWiseReportDataResponseModel ceWiseReportDataResponseModelFromJson(String str) =>
    CeWiseReportDataResponseModel.fromJson(json.decode(str));

String ceWiseReportDataResponseModelToJson(CeWiseReportDataResponseModel data) => json.encode(data.toJson());

class CeWiseReportDataResponseModel {
  int totalCount;
  List<CeWiseReportData> data;

  CeWiseReportDataResponseModel({
    required this.totalCount,
    required this.data,
  });

  factory CeWiseReportDataResponseModel.fromJson(Map<String, dynamic> json) => CeWiseReportDataResponseModel(
        totalCount: json["totalCount"],
        data: List<CeWiseReportData>.from(json["data"].map((x) => CeWiseReportData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "totalCount": totalCount,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class CeWiseReportData {
  int srno;
  String userid;
  double transactionAchieved;
  double transactionTarget;
  double uptimeTarget;
  double uptimeAchieved;
  int atmCount;
  String fullName;
  String emailId;
  String mobileNo;

  CeWiseReportData({
    required this.srno,
    required this.userid,
    required this.transactionAchieved,
    required this.transactionTarget,
    required this.uptimeTarget,
    required this.uptimeAchieved,
    required this.atmCount,
    required this.fullName,
    required this.emailId,
    required this.mobileNo,
  });

  factory CeWiseReportData.fromJson(Map<String, dynamic> json) => CeWiseReportData(
        srno: json["srno"] ?? 0,
        userid: json["userid"] ?? "",
        transactionAchieved: json["transactionAchieved"] ?? 0,
        transactionTarget: json["transactionTarget"] ?? 0,
        uptimeTarget: json["uptimeTarget"] ?? 0,
        uptimeAchieved: json["uptimeAchieved"] ?? 0,
        atmCount: json["atmCount"] ?? 0,
        fullName: json["fullName"] ?? "",
        emailId: json["emailId"] ?? "",
        mobileNo: json["mobileNo"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "userid": userid,
        "transactionAchieved": transactionAchieved,
        "transactionTarget": transactionTarget,
        "uptimeTarget": uptimeTarget,
        "uptimeAchieved": uptimeAchieved,
        "atmCount": atmCount,
        "fullName": fullName,
        "emailId": emailId,
        "mobileNo": mobileNo,
      };
}
