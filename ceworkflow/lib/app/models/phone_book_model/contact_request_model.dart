// To parse this JSON data, do
//
//     final contactRequestModel = contactRequestModelFromJson(jsonString);

import 'dart:convert';

ContactRequestModel contactRequestModelFromJson(String str) => ContactRequestModel.fromJson(json.decode(str));

String contactRequestModelToJson(ContactRequestModel data) => json.encode(data.toJson());

class ContactRequestModel {
  String name;
  String phoneNumber;
  String email;
  String username;

  ContactRequestModel({
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.username,
  });

  factory ContactRequestModel.fromJson(Map<String, dynamic> json) => ContactRequestModel(
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
    username: json["username"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "phoneNumber": phoneNumber,
    "email": email,
    "username": username,
  };
}
