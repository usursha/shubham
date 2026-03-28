// To parse this JSON data, do
//
//     final ticketDetailsGalleryRequestModel = ticketDetailsGalleryRequestModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsGalleryRequestModel ticketDetailsGalleryRequestModelFromJson(
        String str) =>
    TicketDetailsGalleryRequestModel.fromJson(json.decode(str));

String ticketDetailsGalleryRequestModelToJson(
        TicketDetailsGalleryRequestModel data) =>
    json.encode(data.toJson());

class TicketDetailsGalleryRequestModel {
  String ticketNumber;

  TicketDetailsGalleryRequestModel({
    required this.ticketNumber,
  });

  factory TicketDetailsGalleryRequestModel.fromJson(
          Map<String, dynamic> json) =>
      TicketDetailsGalleryRequestModel(
        ticketNumber: json["ticketNumber"],
      );

  Map<String, dynamic> toJson() => {
        "ticketNumber": ticketNumber,
      };
}
