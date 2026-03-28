// To parse this JSON data, do
//
//     final targetMtdAssignedAtmSampatiResponse = targetMtdAssignedAtmSampatiResponseFromJson(jsonString);

import 'dart:convert';

TargetMtdAssignedAtmSampatiResponse targetMtdAssignedAtmSampatiResponseFromJson(
        dynamic str) =>
    TargetMtdAssignedAtmSampatiResponse.fromJson(str);

String targetMtdAssignedAtmSampatiResponseToJson(
        TargetMtdAssignedAtmSampatiResponse data) =>
    json.encode(data.toJson());

class TargetMtdAssignedAtmSampatiResponse {
  String? userId;
  String? requestType;
  String? timeStamp;
  String? responseCode;
  String? status;
  String? responseDescription;
  List<SampattiData>? data;

  TargetMtdAssignedAtmSampatiResponse({
    this.userId,
    this.requestType,
    this.timeStamp,
    this.responseCode,
    this.status,
    this.responseDescription,
    this.data,
  });

  factory TargetMtdAssignedAtmSampatiResponse.fromJson(
          Map<String, dynamic> json) =>
      TargetMtdAssignedAtmSampatiResponse(
        userId: json["userId"],
        requestType: json["requestType"],
        timeStamp: json["timeStamp"],
        responseCode: json["responseCode"],
        status: json["status"],
        responseDescription: json["responseDescription"],
        data: json["data"] == null
            ? []
            : List<SampattiData>.from(json["data"]!.map((x) => SampattiData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "requestType": requestType,
        "timeStamp": timeStamp,
        "responseCode": responseCode,
        "status": status,
        "responseDescription": responseDescription,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class SampattiData {
  String? atmId;
  String? grade;
  String? bankName;
  String? location;
  int? transactionTrend;
  int? uptimeTrend;
  double? downTime;
  String? downTimeInString;
  String? reason;
  int? mtdperformance;
  String? colorCode;
  String? bankType;

  SampattiData({
    this.atmId,
    this.grade,
    this.bankName,
    this.location,
    this.transactionTrend,
    this.uptimeTrend,
    this.downTime,
    this.downTimeInString,
    this.reason,
    this.mtdperformance,
    this.colorCode,
    this.bankType,
  });

  factory SampattiData.fromJson(Map<String, dynamic> json) => SampattiData(
        atmId: json["atmId"],
        grade: json["grade"],
        bankName: json["bankName"],
        location: json["location"],
        transactionTrend: json["transactionTrend"],
        uptimeTrend: json["uptimeTrend"],
        downTime: json["downTime"]?.toDouble(),
        downTimeInString: json["downTimeInString"],
        reason: json["reason"],
        mtdperformance: json["mtdperformance"],
        colorCode: json["colorCode"],
        bankType: json["bankType"],
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "grade": grade,
        "bankName": bankName,
        "location": location,
        "transactionTrend": transactionTrend,
        "uptimeTrend": uptimeTrend,
        "downTime": downTime,
        "downTimeInString": downTimeInString,
        "reason": reason,
        "mtdperformance": mtdperformance,
        "colorCode": colorCode,
        "bankType": bankType,
      };
}
