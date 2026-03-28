// To parse this JSON data, do
//
//     final userStatusChangeRequestModel = userStatusChangeRequestModelFromJson(jsonString);

import 'dart:convert';

UserStatusChangeRequestModel userStatusChangeRequestModelFromJson(String str) =>
    UserStatusChangeRequestModel.fromJson(json.decode(str));

String userStatusChangeRequestModelToJson(UserStatusChangeRequestModel data) =>
    json.encode(data.toJson());

class UserStatusChangeRequestModel {
  String? username;

  UserStatusChangeRequestModel({
    required this.username,
  });

  factory UserStatusChangeRequestModel.fromJson(Map<String, dynamic> json) =>
      UserStatusChangeRequestModel(
        username: json["username"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
      };
}
