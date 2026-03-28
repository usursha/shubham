// To parse this JSON data, do
//
//     final updateRemarkResponseModel = updateRemarkResponseModelFromJson(jsonString);

import 'dart:convert';

UpdateRemarkResponseModel updateRemarkResponseModelFromJson(String str) => UpdateRemarkResponseModel.fromJson(json.decode(str));

String updateRemarkResponseModelToJson(UpdateRemarkResponseModel data) => json.encode(data.toJson());

class UpdateRemarkResponseModel {
  String statusCode;
  String message;

  UpdateRemarkResponseModel({
    required this.statusCode,
    required this.message,
  });

  factory UpdateRemarkResponseModel.fromJson(Map<String, dynamic> json) => UpdateRemarkResponseModel(
    statusCode: json["statusCode"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "message": message,
  };
}
