// To parse this JSON data, do
//
//     final commentEtaByCmResponseModel = commentEtaByCmResponseModelFromJson(jsonString);

import 'dart:convert';

CommentEtaByCmResponseModel commentEtaByCmResponseModelFromJson(String str) =>
    CommentEtaByCmResponseModel.fromJson(json.decode(str));

String commentEtaByCmResponseModelToJson(CommentEtaByCmResponseModel data) =>
    json.encode(data.toJson());

class CommentEtaByCmResponseModel {
  String statusCode;
  String message;

  CommentEtaByCmResponseModel({
    required this.statusCode,
    required this.message,
  });

  factory CommentEtaByCmResponseModel.fromJson(Map<String, dynamic> json) =>
      CommentEtaByCmResponseModel(
        statusCode: json["statusCode"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "statusCode": statusCode,
        "message": message,
      };
}
