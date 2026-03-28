// To parse this JSON data, do
//
//     final customerRemarkRequestModel = customerRemarkRequestModelFromJson(jsonString);

import 'dart:convert';

CustomerRemarkRequestModel customerRemarkRequestModelFromJson(String str) =>
    CustomerRemarkRequestModel.fromJson(json.decode(str));

String customerRemarkRequestModelToJson(CustomerRemarkRequestModel data) =>
    json.encode(data.toJson());

class CustomerRemarkRequestModel {
  String subcallType;
  String broadCategory;

  CustomerRemarkRequestModel({
    required this.subcallType,
    required this.broadCategory,
  });

  factory CustomerRemarkRequestModel.fromJson(Map<String, dynamic> json) =>
      CustomerRemarkRequestModel(
        subcallType: json["subcallType"],
        broadCategory: json["broadCategory"],
      );

  Map<String, dynamic> toJson() => {
        "subcallType": subcallType,
        "broadCategory": broadCategory,
      };
}
