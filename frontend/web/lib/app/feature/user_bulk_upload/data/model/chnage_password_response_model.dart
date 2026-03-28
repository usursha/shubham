// To parse this JSON data, do
//
//     final changePasswordResponseModel = changePasswordResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:ops360/app/feature/user_bulk_upload/domain/entity/chnage_password_entity.dart';

ChangePasswordResponseModel changePasswordResponseModelFromJson(String str) =>
    ChangePasswordResponseModel.fromJson(json.decode(str));

String changePasswordResponseModelToJson(ChangePasswordResponseModel data) =>
    json.encode(data.toJson());

class ChangePasswordResponseModel {
  int responseCode;
  String message;
  Data data;

  ChangePasswordResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory ChangePasswordResponseModel.fromJson(Map<String, dynamic> json) =>
      ChangePasswordResponseModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": data.toJson(),
      };

  toEntity() => ChangePasswordEntity(data: data);
}

class Data {
  String? message;

  Data({
    required this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        message: json["message"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "message": message,
      };
}
