// To parse this JSON data, do
//
//     final downloadDocumentRequest = downloadDocumentRequestFromJson(jsonString);

import 'dart:convert';

DownloadDocumentRequest downloadDocumentRequestFromJson(String str) => DownloadDocumentRequest.fromJson(json.decode(str));

String downloadDocumentRequestToJson(DownloadDocumentRequest data) => json.encode(data.toJson());

class DownloadDocumentRequest {
  String? monthYear;
  String? userType;

  DownloadDocumentRequest({
    this.monthYear,
    this.userType,
  });

  factory DownloadDocumentRequest.fromJson(Map<String, dynamic> json) => DownloadDocumentRequest(
    monthYear: json["monthYear"],
    userType: json["userType"],
  );

  Map<String, dynamic> toJson() => {
    "monthYear": monthYear,
    "userType": userType,
  };
}
