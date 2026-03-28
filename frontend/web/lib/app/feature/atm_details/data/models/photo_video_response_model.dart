// To parse this JSON data, do
//
//     final photoVideoResponseModel = photoVideoResponseModelFromJson(jsonString);

import 'dart:convert';

List<PhotoVideoResponseModel> photoVideoResponseModelFromJson(String str) =>
    List<PhotoVideoResponseModel>.from(
        json.decode(str).map((x) => PhotoVideoResponseModel.fromJson(x)));

String photoVideoResponseModelToJson(List<PhotoVideoResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class PhotoVideoResponseModel {
  int sr;
  String atmId;
  String ticketNumber;
  String createdDate;
  String createdTime;
  String error;
  String remark;
  String document;

  PhotoVideoResponseModel({
    required this.sr,
    required this.atmId,
    required this.ticketNumber,
    required this.createdDate,
    required this.createdTime,
    required this.error,
    required this.remark,
    required this.document,
  });

  factory PhotoVideoResponseModel.fromJson(Map<String, dynamic> json) =>
      PhotoVideoResponseModel(
        sr: json["sr"] ?? 0,
        atmId: json["atm_id"] ?? "",
        ticketNumber: json["ticket_number"] ?? "",
        createdDate: json["created_date"] ?? "",
        createdTime: json["created_time"] ?? "",
        error: json["error"] ?? "",
        remark: json["remark"] ?? "",
        document: json["document"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "sr": sr,
        "atm_id": atmId,
        "ticket_number": ticketNumber,
        "created_date": createdDate,
        "created_time": createdTime,
        "error": error,
        "remark": remark,
        "document": document,
      };
}
