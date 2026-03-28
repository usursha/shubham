// To parse this JSON data, do
//
//     final subCallTypeRequestModel = subCallTypeRequestModelFromJson(jsonString);

import 'dart:convert';

SubCallTypeRequestModel subCallTypeRequestModelFromJson(String str) =>
    SubCallTypeRequestModel.fromJson(json.decode(str));

String subCallTypeRequestModelToJson(SubCallTypeRequestModel data) =>
    json.encode(data.toJson());

class SubCallTypeRequestModel {
  String category;

  SubCallTypeRequestModel({
    required this.category,
  });

  factory SubCallTypeRequestModel.fromJson(Map<String, dynamic> json) =>
      SubCallTypeRequestModel(
        category: json["category"],
      );

  Map<String, dynamic> toJson() => {
        "category": category,
      };
}
