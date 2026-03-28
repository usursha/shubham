// To parse this JSON data, do
//
//     final userDetailsUpdateResponseModel = userDetailsUpdateResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_details_update_entity.dart';

UserDetailsUpdateResponseModel userDetailsUpdateResponseModelFromJson(
        String str) =>
    UserDetailsUpdateResponseModel.fromJson(json.decode(str));

String userDetailsUpdateResponseModelToJson(
        UserDetailsUpdateResponseModel data) =>
    json.encode(data.toJson());

class UserDetailsUpdateResponseModel {
  int responseCode;
  String message;
  Data data;

  UserDetailsUpdateResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory UserDetailsUpdateResponseModel.fromJson(Map<String, dynamic> json) =>
      UserDetailsUpdateResponseModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": data.toJson(),
      };

  toEntity() => UserDetailsUpdateEntity(userCreationData: data);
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
