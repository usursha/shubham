// To parse this JSON data, do
//
//     final ticketDetailsRequestModel = ticketDetailsRequestModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsRequestModel ticketDetailsRequestModelFromJson(String str) =>
    TicketDetailsRequestModel.fromJson(json.decode(str));

String ticketDetailsRequestModelToJson(TicketDetailsRequestModel data) =>
    json.encode(data.toJson());

class TicketDetailsRequestModel {
  String atmid;
  String ticketno;

  TicketDetailsRequestModel({
    required this.atmid,
    required this.ticketno,
  });

  factory TicketDetailsRequestModel.fromJson(Map<String, dynamic> json) =>
      TicketDetailsRequestModel(
        atmid: json["atmid"],
        ticketno: json["ticketno"],
      );

  Map<String, dynamic> toJson() => {
        "atmid": atmid,
        "ticketno": ticketno,
      };
}
