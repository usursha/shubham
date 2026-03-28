// To parse this JSON data, do
//
//     final customerRemarkResponseModel = customerRemarkResponseModelFromJson(jsonString);

import 'dart:convert';

List<CustomerRemarkResponseModel> customerRemarkResponseModelFromJson(
        String str) =>
    List<CustomerRemarkResponseModel>.from(
        json.decode(str).map((x) => CustomerRemarkResponseModel.fromJson(x)));

String customerRemarkResponseModelToJson(
        List<CustomerRemarkResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CustomerRemarkResponseModel {
  String remarks;

  CustomerRemarkResponseModel({
    required this.remarks,
  });

  factory CustomerRemarkResponseModel.fromJson(Map<String, dynamic> json) =>
      CustomerRemarkResponseModel(
        remarks: json["remarks"],
      );

  Map<String, dynamic> toJson() => {
        "remarks": remarks,
      };
}
