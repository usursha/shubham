// To parse this JSON data, do
//
//     final telemtryResponse = telemtryResponseFromJson(jsonString);

import 'dart:convert';

TelemtryResponse telemtryResponseFromJson(String str) => TelemtryResponse.fromJson(json.decode(str));

String telemtryResponseToJson(TelemtryResponse data) => json.encode(data.toJson());

class TelemtryResponse {
  final int? responseCode;
  final String? message;
  final Data? data;
  final dynamic error;
  final dynamic timeStamp;

  TelemtryResponse({
    this.responseCode,
    this.message,
    this.data,
    this.error,
    this.timeStamp,
  });

  factory TelemtryResponse.fromJson(Map<String, dynamic> json) => TelemtryResponse(
    responseCode: json["responseCode"],
    message: json["message"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    error: json["error"],
    timeStamp: json["timeStamp"],
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data?.toJson(),
    "error": error,
    "timeStamp": timeStamp,
  };
}

class Data {
  final String? successMessage;

  Data({
    this.successMessage,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    successMessage: json["successMessage"],
  );

  Map<String, dynamic> toJson() => {
    "successMessage": successMessage,
  };
}
