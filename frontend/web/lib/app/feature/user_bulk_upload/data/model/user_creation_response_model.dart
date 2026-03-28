// To parse this JSON data, do
//
//     final userCreationResponseModel = userCreationResponseModelFromJson(jsonString);

import 'dart:convert';

import '../../domain/entity/user_creation_entity.dart';

UserCreationResponseModel userCreationResponseModelFromJson(String str) =>
    UserCreationResponseModel.fromJson(json.decode(str));

String userCreationResponseModelToJson(UserCreationResponseModel data) =>
    json.encode(data.toJson());

class UserCreationResponseModel {
  int responseCode;
  String message;
  Data data;

  UserCreationResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory UserCreationResponseModel.fromJson(Map<String, dynamic> json) =>
      UserCreationResponseModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": data.toJson(),
      };

  //toEntity() => UserCreationEntity(userCreationData: data);
}

Data dataUserCreationResponseModelFromJson(String str) =>
    Data.fromJson(json.decode(str));

String dataUserCreationResponseModelToJson(Data data) =>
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

  toEntity() => UserCreationEntity(userCreationData: message ?? '');
}
