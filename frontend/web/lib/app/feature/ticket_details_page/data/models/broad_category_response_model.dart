// To parse this JSON data, do
//
//     final broadCategoryResponseModel = broadCategoryResponseModelFromJson(jsonString);

import 'dart:convert';

BroadCategoryResponseModel broadCategoryResponseModelFromJson(String str) =>
    BroadCategoryResponseModel.fromJson(json.decode(str));

String broadCategoryResponseModelToJson(BroadCategoryResponseModel data) =>
    json.encode(data.toJson());

class BroadCategoryResponseModel {
  dynamic selectedCategory;
  List<BroadCategoryDto> broadCategoryDtos;

  BroadCategoryResponseModel({
    required this.selectedCategory,
    required this.broadCategoryDtos,
  });

  factory BroadCategoryResponseModel.fromJson(Map<String, dynamic> json) =>
      BroadCategoryResponseModel(
        selectedCategory: json["selectedCategory"],
        broadCategoryDtos: List<BroadCategoryDto>.from(
            json["broadCategoryDtos"].map((x) => BroadCategoryDto.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "selectedCategory": selectedCategory,
        "broadCategoryDtos":
            List<dynamic>.from(broadCategoryDtos.map((x) => x.toJson())),
      };
}

class BroadCategoryDto {
  String category;

  BroadCategoryDto({
    required this.category,
  });

  factory BroadCategoryDto.fromJson(Map<String, dynamic> json) =>
      BroadCategoryDto(
        category: json["category"],
      );

  Map<String, dynamic> toJson() => {
        "category": category,
      };
}
