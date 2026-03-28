// To parse this JSON data, do
//
//     final ticketDetailsDownTimeResponseModel = ticketDetailsDownTimeResponseModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsDownTimeResponseModel ticketDetailsDownTimeResponseModelFromJson(
        String str) =>
    TicketDetailsDownTimeResponseModel.fromJson(json.decode(str));

String ticketDetailsDownTimeResponseModelToJson(
        TicketDetailsDownTimeResponseModel data) =>
    json.encode(data.toJson());

class TicketDetailsDownTimeResponseModel {
  int srNo;
  DateTime createdDate;
  String duration;

  TicketDetailsDownTimeResponseModel({
    required this.srNo,
    required this.createdDate,
    required this.duration,
  });

  factory TicketDetailsDownTimeResponseModel.fromJson(
          Map<String, dynamic> json) =>
      TicketDetailsDownTimeResponseModel(
        srNo: json["srNo"],
        createdDate: DateTime.parse(json["createdDate"]),
        duration: json["duration"],
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "createdDate": createdDate.toIso8601String(),
        "duration": duration,
      };
}
