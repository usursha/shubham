// To parse this JSON data, do
//
//     final downloadFileModel = downloadFileModelFromJson(jsonString);

import 'dart:convert';

DownloadFileModel downloadFileModelFromJson(String str) =>
    DownloadFileModel.fromJson(json.decode(str));

String downloadFileModelToJson(DownloadFileModel data) =>
    json.encode(data.toJson());

class DownloadFileModel {
  String fileName;
  String data;

  DownloadFileModel({
    required this.fileName,
    required this.data,
  });

  factory DownloadFileModel.fromJson(Map<String, dynamic> json) =>
      DownloadFileModel(
        fileName: json["fileName"],
        data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "fileName": fileName,
        "data": data,
      };
}
