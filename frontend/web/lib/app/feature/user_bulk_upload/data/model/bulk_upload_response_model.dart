// To parse this JSON data, do
//
//     final bulkUploadResponseModel = bulkUploadResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:ops360/app/feature/user_bulk_upload/domain/entity/bulk_upload_entity.dart';

BulkUploadResponseModel bulkUploadResponseModelFromJson(String str) =>
    BulkUploadResponseModel.fromJson(json.decode(str));

String bulkUploadResponseModelToJson(BulkUploadResponseModel data) =>
    json.encode(data.toJson());

class BulkUploadResponseModel {
  int? responseCode;
  String? message;
  Data data;

  BulkUploadResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory BulkUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      BulkUploadResponseModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": data.toJson(),
      };

  toEntity() => BulkUserUploadEntity(data: data.message ?? "");
}

Data dataBulkUploadResponseModelFromJson(String str) =>
    Data.fromJson(json.decode(str));

String dataBulkUploadResponseModelToJson(Data data) =>
    json.encode(data.toJson());

class Data {
  String? message;

  Data({
    required this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
      };

  toEntity() => BulkUserUploadEntity(data: message ?? "");
}
