// To parse this JSON data, do
//
//     final langaugeList = langaugeListFromJson(jsonString);

import 'dart:convert';

List<LangaugeList> langaugeListFromJson(dynamic str) => List<LangaugeList>.from(str.map((x) => LangaugeList.fromJson(x)));

String langaugeListToJson(List<LangaugeList> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class LangaugeList {
    int id;
    String languageLevel;
    String name;
    String languageCode;

    LangaugeList({
        required this.id,
        required this.languageLevel,
        required this.name,
        required this.languageCode,
    });

    factory LangaugeList.fromJson(Map<String, dynamic> json) => LangaugeList(
        id: json["id"] ?? 0,
        languageLevel: json["languageLevel"] ?? "",
        name: json["name"] ?? "",
        languageCode: json["languageCode"] ?? "",
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "languageLevel": languageLevel,
        "name": name,
        "languageCode": languageCode,
    };
}
