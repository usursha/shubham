// To parse this JSON data, do
//
//     final languageResponseModel = languageResponseModelFromJson(jsonString);

import 'dart:convert';

List<LanguageResponseModel> languageResponseModelFromJson(String str) => List<LanguageResponseModel>.from(json.decode(str).map((x) => LanguageResponseModel.fromJson(x)));

String languageResponseModelToJson(List<LanguageResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class LanguageResponseModel {
  String languageLevel;
  String name;
  String languageCode;

  LanguageResponseModel({
    required this.languageLevel,
    required this.name,
    required this.languageCode,
  });

  factory LanguageResponseModel.fromJson(Map<String, dynamic> json) => LanguageResponseModel(
    languageLevel: json["languageLevel"] ?? "",
    name: json["name"] ?? "",
    languageCode: json["languageCode"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "languageLevel": languageLevel,
    "name": name,
    "languageCode": languageCode,
  };
}
