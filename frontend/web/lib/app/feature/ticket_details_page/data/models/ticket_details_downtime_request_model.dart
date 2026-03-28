// To parse this JSON data, do
//
//     final ticketDetailsDownTimeRequestModel = ticketDetailsDownTimeRequestModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsDownTimeRequestModel ticketDetailsDownTimeRequestModelFromJson(
        String str) =>
    TicketDetailsDownTimeRequestModel.fromJson(json.decode(str));

String ticketDetailsDownTimeRequestModelToJson(
        TicketDetailsDownTimeRequestModel data) =>
    json.encode(data.toJson());

class TicketDetailsDownTimeRequestModel {
  String atmId;
  String ticketNumber;

  TicketDetailsDownTimeRequestModel({
    required this.atmId,
    required this.ticketNumber,
  });

  factory TicketDetailsDownTimeRequestModel.fromJson(
          Map<String, dynamic> json) =>
      TicketDetailsDownTimeRequestModel(
        atmId: json["atmId"],
        ticketNumber: json["ticketNumber"],
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "ticketNumber": ticketNumber,
      };
}
