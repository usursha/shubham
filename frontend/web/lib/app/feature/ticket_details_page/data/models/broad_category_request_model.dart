// To parse this JSON data, do
//
//     final broadCategoryRequestModel = broadCategoryRequestModelFromJson(jsonString);

import 'dart:convert';

BroadCategoryRequestModel broadCategoryRequestModelFromJson(String str) =>
    BroadCategoryRequestModel.fromJson(json.decode(str));

String broadCategoryRequestModelToJson(BroadCategoryRequestModel data) =>
    json.encode(data.toJson());

class BroadCategoryRequestModel {
  String broadCategory;

  BroadCategoryRequestModel({
    required this.broadCategory,
  });

  factory BroadCategoryRequestModel.fromJson(Map<String, dynamic> json) =>
      BroadCategoryRequestModel(
        broadCategory: json["broad-category"],
      );

  Map<String, dynamic> toJson() => {
        "broad-category": broadCategory,
      };
}
