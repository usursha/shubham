// To parse this JSON data, do
//
//     final addContactResponseModel = addContactResponseModelFromJson(jsonString);

import 'dart:convert';

AddContactResponseModel addContactResponseModelFromJson(dynamic str) => AddContactResponseModel.fromJson(str);

String addContactResponseModelToJson(AddContactResponseModel data) => json.encode(data.toJson());

class AddContactResponseModel {
  String message;

  AddContactResponseModel({
    required this.message,
  });

  factory AddContactResponseModel.fromJson(Map<String, dynamic> json) => AddContactResponseModel(
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
  };
}
