// To parse this JSON data, do
//
//     final subCallTypeResponseModel = subCallTypeResponseModelFromJson(jsonString);

import 'dart:convert';

List<SubCallTypeResponseModel> subCallTypeResponseModelFromJson(String str) =>
    List<SubCallTypeResponseModel>.from(
        json.decode(str).map((x) => SubCallTypeResponseModel.fromJson(x)));

String subCallTypeResponseModelToJson(List<SubCallTypeResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SubCallTypeResponseModel {
  String name;
  String etaEnable;
  String updateEnable;

  SubCallTypeResponseModel({
    required this.name,
    required this.etaEnable,
    required this.updateEnable,
  });

  factory SubCallTypeResponseModel.fromJson(Map<String, dynamic> json) =>
      SubCallTypeResponseModel(
        name: json["name"],
        etaEnable: json["etaEnable"],
        updateEnable: json["updateEnable"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "etaEnable": etaEnable,
        "updateEnable": updateEnable,
      };
}
