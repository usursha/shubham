// To parse this JSON data, do
//
//     final downloadDocumentResponse = downloadDocumentResponseFromJson(jsonString);

import 'dart:convert';

DownloadDocumentResponse downloadDocumentResponseFromJson(String str) => DownloadDocumentResponse.fromJson(json.decode(str));

String downloadDocumentResponseToJson(DownloadDocumentResponse data) => json.encode(data.toJson());

class DownloadDocumentResponse {
  String? message;

  DownloadDocumentResponse({
    this.message,
  });

  factory DownloadDocumentResponse.fromJson(Map<String, dynamic> json) => DownloadDocumentResponse(
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
  };
}
