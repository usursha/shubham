// To parse this JSON data, do
//
//     final guidelinesResponseModel = guidelinesResponseModelFromJson(jsonString);

import 'dart:convert';

GuidelinesResponseModel guidelinesResponseModelFromJson(String str) => GuidelinesResponseModel.fromJson(json.decode(str));

String guidelinesResponseModelToJson(GuidelinesResponseModel data) => json.encode(data.toJson());

class GuidelinesResponseModel {
  dynamic srno;
  String content;

  GuidelinesResponseModel({
    required this.srno,
    required this.content,
  });

  factory GuidelinesResponseModel.fromJson(Map<String, dynamic> json) => GuidelinesResponseModel(
    srno: json["srno"],
    content: json["content"],
  );

  Map<String, dynamic> toJson() => {
    "srno": srno,
    "content": content,
  };
}
