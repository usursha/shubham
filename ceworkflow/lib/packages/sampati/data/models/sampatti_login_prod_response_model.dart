// To parse this JSON data, do
//
//     final sampattiLoginProdResponseModel = sampattiLoginProdResponseModelFromJson(jsonString);

import 'dart:convert';

SampattiLoginProdResponseModel sampattiLoginProdResponseModelFromJson(dynamic str) => SampattiLoginProdResponseModel.fromJson(str);

String sampattiLoginProdResponseModelToJson(SampattiLoginProdResponseModel data) => json.encode(data.toJson());

class SampattiLoginProdResponseModel {
  String userId;
  String requestType;
  DateTime timeStamp;
  String responseCode;
  String status;
  String responseDescription;
  String data;

  SampattiLoginProdResponseModel({
    required this.userId,
    required this.requestType,
    required this.timeStamp,
    required this.responseCode,
    required this.status,
    required this.responseDescription,
    required this.data,
  });

  factory SampattiLoginProdResponseModel.fromJson(Map<String, dynamic> json) => SampattiLoginProdResponseModel(
    userId: json["userId"],
    requestType: json["requestType"],
    timeStamp: DateTime.parse(json["timeStamp"]),
    responseCode: json["responseCode"],
    status: json["status"],
    responseDescription: json["responseDescription"],
    data: json["data"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "requestType": requestType,
    "timeStamp": timeStamp.toIso8601String(),
    "responseCode": responseCode,
    "status": status,
    "responseDescription": responseDescription,
    "data": data,
  };
}
