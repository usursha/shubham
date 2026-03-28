// To parse this JSON data, do
//
//     final knowlarityCallResponseModel = knowlarityCallResponseModelFromJson(jsonString);

import 'dart:convert';

KnowlarityCallResponseModel knowlarityCallResponseModelFromJson(String str) => KnowlarityCallResponseModel.fromJson(json.decode(str));

String knowlarityCallResponseModelToJson(KnowlarityCallResponseModel data) => json.encode(data.toJson());

class KnowlarityCallResponseModel {
  int responseCode;
  String message;
  Data data;

  KnowlarityCallResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory KnowlarityCallResponseModel.fromJson(Map<String, dynamic> json) => KnowlarityCallResponseModel(
    responseCode: json["responseCode"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data.toJson(),
  };
}

class Data {
  String statusCode;
  String message;

  Data({
    required this.statusCode,
    required this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    statusCode: json["statusCode"] ?? "",
    message: json["message"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "message": message,
  };
}
