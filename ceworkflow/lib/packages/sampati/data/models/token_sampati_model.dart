// To parse this JSON data, do
//
//     final tokenSampatiResponse = tokenSampatiResponseFromJson(jsonString);

import 'dart:convert';

TokenSampatiResponse tokenSampatiResponseFromJson(dynamic str) =>
    TokenSampatiResponse.fromJson(str);

String tokenSampatiResponseToJson(TokenSampatiResponse data) =>
    json.encode(data.toJson());

class TokenSampatiResponse {
  String? userId;
  String? requestType;
  String? timeStamp;
  String? responseCode;
  String? status;
  String? responseDescription;
  String? data;

  TokenSampatiResponse({
    this.userId,
    this.requestType,
    this.timeStamp,
    this.responseCode,
    this.status,
    this.responseDescription,
    this.data,
  });

  factory TokenSampatiResponse.fromJson(Map<String, dynamic> json) =>
      TokenSampatiResponse(
        userId: json["userId"],
        requestType: json["requestType"],
        timeStamp: json["timeStamp"],
        responseCode: json["responseCode"],
        status: json["status"],
        responseDescription: json["responseDescription"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "requestType": requestType,
        "timeStamp": timeStamp,
        "responseCode": responseCode,
        "status": status,
        "responseDescription": responseDescription,
        "data": data,
      };
}
