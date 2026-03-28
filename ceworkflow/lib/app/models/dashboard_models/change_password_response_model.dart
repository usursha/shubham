// To parse this JSON data, do
//
//     final changePasswordResponseModel = changePasswordResponseModelFromJson(jsonString);

import 'dart:convert';

ChangePasswordResponseModel changePasswordResponseModelFromJson(dynamic str) => ChangePasswordResponseModel.fromJson(str);

String changePasswordResponseModelToJson(ChangePasswordResponseModel data) => json.encode(data.toJson());

class ChangePasswordResponseModel {
  int? responseCode;
  String? message;
  ChangePasswordData? data;

  ChangePasswordResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory ChangePasswordResponseModel.fromJson(Map<String, dynamic> json) => ChangePasswordResponseModel(
    responseCode: json["responseCode"] ?? 0,
    message: json["message"] ?? "",
    data: json["data"] == null ? null : ChangePasswordData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data!.toJson(),
  };
}

class ChangePasswordData {
  String message;

  ChangePasswordData({
    required this.message,
  });

  factory ChangePasswordData.fromJson(Map<String, dynamic> json) => ChangePasswordData(
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
  };
}
