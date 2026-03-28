// To parse this JSON data, do
//
//     final userStatusChangeResponseModel = userStatusChangeResponseModelFromJson(jsonString);

import 'dart:convert';

import '../../domain/entity/user_status_chnage_entity.dart';

UserStatusChangeResponseModel userStatusChangeResponseModelFromJson(
        String str) =>
    UserStatusChangeResponseModel.fromJson(json.decode(str));

String userStatusChangeResponseModelToJson(
        UserStatusChangeResponseModel data) =>
    json.encode(data.toJson());

class UserStatusChangeResponseModel {
  int responseCode;
  String message;
  Data data;

  UserStatusChangeResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory UserStatusChangeResponseModel.fromJson(Map<String, dynamic> json) =>
      UserStatusChangeResponseModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": data.toJson(),
      };

  // toEntity() => UserStatusChangeEntity(data: data);
}

Data dataUserStatusChangeResponseModelFromJson(String str) =>
    Data.fromJson(json.decode(str));

String dataUserStatusChangeResponseModelToJson(Data data) =>
    json.encode(data.toJson());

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

  toEntity() => UserStatusChangeEntity(data: message ?? "");
}
