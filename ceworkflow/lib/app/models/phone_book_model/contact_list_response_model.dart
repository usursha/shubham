// To parse this JSON data, do
//
//     final contactListResponseModel = contactListResponseModelFromJson(jsonString);

import 'dart:convert';

List<ContactListResponseModel> contactListResponseModelFromJson(dynamic str) => List<ContactListResponseModel>.from(str.map((x) => ContactListResponseModel.fromJson(x)));

String contactListResponseModelToJson(List<ContactListResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ContactListResponseModel {
  String name;
  String phoneNumber;
  String email;

  ContactListResponseModel({
    required this.name,
    required this.phoneNumber,
    required this.email,
  });

  factory ContactListResponseModel.fromJson(Map<String, dynamic> json) => ContactListResponseModel(
    name: json["name"],
    phoneNumber: json["phoneNumber"],
    email: json["email"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "phoneNumber": phoneNumber,
    "email": email,
  };
}
