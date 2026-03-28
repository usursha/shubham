// To parse this JSON data, do
//
//     final upTImeTrendResponse = upTImeTrendResponseFromJson(jsonString);

import 'dart:convert';

UpTImeTrendResponse upTImeTrendResponseFromJson(String str) =>
    UpTImeTrendResponse.fromJson(json.decode(str));

String upTImeTrendResponseToJson(UpTImeTrendResponse data) =>
    json.encode(data.toJson());

class UpTImeTrendResponse {
  String userId;
  String requestType;
  String timeStamp;
  String responseCode;
  String status;
  String responseDescription;
  List<Datum> data;

  UpTImeTrendResponse({
    required this.userId,
    required this.requestType,
    required this.timeStamp,
    required this.responseCode,
    required this.status,
    required this.responseDescription,
    required this.data,
  });

  factory UpTImeTrendResponse.fromJson(Map<String, dynamic> json) =>
      UpTImeTrendResponse(
        userId: json["userId"],
        requestType: json["requestType"],
        timeStamp: json["timeStamp"],
        responseCode: json["responseCode"],
        status: json["status"],
        responseDescription: json["responseDescription"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "requestType": requestType,
        "timeStamp": timeStamp,
        "responseCode": responseCode,
        "status": status,
        "responseDescription": responseDescription,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String atmId;
  String grade;
  String bankName;
  String location;
  int transactionTrend;
  int? uptimeTrend;
  int downTime;
  dynamic downTimeInString;
  dynamic reason;
  int mtdperformance;
  String colorCode;
  String bankType;

  Datum({
    required this.atmId,
    required this.grade,
    required this.bankName,
    required this.location,
    required this.transactionTrend,
    required this.uptimeTrend,
    required this.downTime,
    required this.downTimeInString,
    required this.reason,
    required this.mtdperformance,
    required this.colorCode,
    required this.bankType,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        atmId: json["atmId"],
        grade: json["grade"],
        bankName: json["bankName"],
        location: json["location"],
        transactionTrend: json["transactionTrend"],
        uptimeTrend: json["uptimeTrend"],
        downTime: json["downTime"],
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
