// To parse this JSON data, do
//
//     final ticketArchiveDownloadResponseModel = ticketArchiveDownloadResponseModelFromJson(jsonString);

import 'dart:convert';

TicketArchiveDownloadResponseModel ticketArchiveDownloadResponseModelFromJson(
        String str) =>
    TicketArchiveDownloadResponseModel.fromJson(json.decode(str));

String ticketArchiveDownloadResponseModelToJson(
        TicketArchiveDownloadResponseModel data) =>
    json.encode(data.toJson());

class TicketArchiveDownloadResponseModel {
  dynamic id;
  String statusCode;
  String message;
  DownloadData data;

  TicketArchiveDownloadResponseModel({
    required this.id,
    required this.statusCode,
    required this.message,
    required this.data,
  });

  factory TicketArchiveDownloadResponseModel.fromJson(
          Map<String, dynamic> json) =>
      TicketArchiveDownloadResponseModel(
        id: json["id"],
        statusCode: json["statusCode"],
        message: json["message"],
        data: DownloadData.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "statusCode": statusCode,
        "message": message,
        "data": data.toJson(),
      };
}

class DownloadData {
  CsvExcelData excelData;
  CsvExcelData csvData;

  DownloadData({
    required this.excelData,
    required this.csvData,
  });

  factory DownloadData.fromJson(Map<String, dynamic> json) => DownloadData(
        excelData: CsvExcelData.fromJson(json["excelData"]),
        csvData: CsvExcelData.fromJson(json["csvData"]),
      );

  Map<String, dynamic> toJson() => {
        "excelData": excelData.toJson(),
        "csvData": csvData.toJson(),
      };
}

class CsvExcelData {
  String base64;
  String downloadLink;

  CsvExcelData({
    required this.base64,
    required this.downloadLink,
  });

  factory CsvExcelData.fromJson(Map<String, dynamic> json) => CsvExcelData(
        base64: json["base64"],
        downloadLink: json["downloadLink"],
      );

  Map<String, dynamic> toJson() => {
        "base64": base64,
        "downloadLink": downloadLink,
      };
}
