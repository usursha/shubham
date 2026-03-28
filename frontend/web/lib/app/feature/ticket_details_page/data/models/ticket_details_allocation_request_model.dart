// To parse this JSON data, do
//
//     final ticketDetailsAllocationRequestModel = ticketDetailsAllocationRequestModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsAllocationRequestModel ticketDetailsAllocationRequestModelFromJson(
        String str) =>
    TicketDetailsAllocationRequestModel.fromJson(json.decode(str));

String ticketDetailsAllocationRequestModelToJson(
        TicketDetailsAllocationRequestModel data) =>
    json.encode(data.toJson());

class TicketDetailsAllocationRequestModel {
  String atmId;
  String ticketNumber;

  TicketDetailsAllocationRequestModel({
    required this.atmId,
    required this.ticketNumber,
  });

  factory TicketDetailsAllocationRequestModel.fromJson(
          Map<String, dynamic> json) =>
      TicketDetailsAllocationRequestModel(
        atmId: json["atm_id"],
        ticketNumber: json["ticket_number"],
      );

  Map<String, dynamic> toJson() => {
        "atm_id": atmId,
        "ticket_number": ticketNumber,
      };
}
