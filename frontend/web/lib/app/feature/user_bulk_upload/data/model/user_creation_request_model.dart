// To parse this JSON data, do
//
//     final userCreationRequestModel = userCreationRequestModelFromJson(jsonString);

import 'dart:convert';

UserCreationRequestModel userCreationRequestModelFromJson(String str) =>
    UserCreationRequestModel.fromJson(json.decode(str));

String userCreationRequestModelToJson(UserCreationRequestModel data) =>
    json.encode(data.toJson());

class UserCreationRequestModel {
  String? username;
  String? firstName;
  String? lastName;
  String? email;
  String? groupName;
  String? mobile;

  UserCreationRequestModel(
      {required this.username,
      required this.firstName,
      required this.lastName,
      required this.email,
      required this.groupName,
      required this.mobile});

  factory UserCreationRequestModel.fromJson(Map<String, dynamic> json) =>
      UserCreationRequestModel(
        username: json["username"] ?? "",
        firstName: json["firstName"] ?? "",
        lastName: json["lastName"] ?? "",
        email: json["email"] ?? "",
        groupName: json['groupName'] ?? "",
        mobile: json["mobile"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "groupName": groupName,
        "mobile": mobile,
      };
}
