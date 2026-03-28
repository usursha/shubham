// To parse this JSON data, do
//
//     final photoVideoRequestModel = photoVideoRequestModelFromJson(jsonString);

import 'dart:convert';

PhotoVideoRequestModel photoVideoRequestModelFromJson(String str) =>
    PhotoVideoRequestModel.fromJson(json.decode(str));

String photoVideoRequestModelToJson(PhotoVideoRequestModel data) =>
    json.encode(data.toJson());

class PhotoVideoRequestModel {
  String atmId;

  PhotoVideoRequestModel({
    required this.atmId,
  });

  factory PhotoVideoRequestModel.fromJson(Map<String, dynamic> json) =>
      PhotoVideoRequestModel(
        atmId: json["atm_id"],
      );

  Map<String, dynamic> toJson() => {
        "atm_id": atmId,
      };
}
