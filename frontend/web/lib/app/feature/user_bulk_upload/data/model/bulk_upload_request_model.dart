// To parse this JSON data, do
//
//     final bulkUploadRequestModel = bulkUploadRequestModelFromJson(jsonString);

import 'dart:convert';

BulkUploadRequestModel bulkUploadRequestModelFromJson(String str) =>
    BulkUploadRequestModel.fromJson(json.decode(str));

String bulkUploadRequestModelToJson(BulkUploadRequestModel data) =>
    json.encode(data.toJson());

class BulkUploadRequestModel {
  String file;
  String fileName;

  BulkUploadRequestModel({required this.file, required this.fileName});

  factory BulkUploadRequestModel.fromJson(Map<String, dynamic> json) =>
      BulkUploadRequestModel(
          file: json["base64String"], fileName: json['filename']);

  Map<String, dynamic> toJson() => {"base64String": file, "filename": fileName};
}
