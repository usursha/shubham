// To parse this JSON data, do
//
//     final ticketCreationDetailsResponse = ticketCreationDetailsResponseFromJson(jsonString);

import 'dart:convert';

TicketCreationDetailsResponse ticketCreationDetailsResponseFromJson(
        String str) =>
    TicketCreationDetailsResponse.fromJson(json.decode(str));

String ticketCreationDetailsResponseToJson(
        TicketCreationDetailsResponse data) =>
    json.encode(data.toJson());

class TicketCreationDetailsResponse {
  String? srno;
  String? ticketNumber;
  String? createdBy;
  String? createdTime;

  TicketCreationDetailsResponse({
    required this.srno,
    required this.ticketNumber,
    required this.createdBy,
    required this.createdTime,
  });

  factory TicketCreationDetailsResponse.fromJson(Map<String, dynamic> json) =>
      TicketCreationDetailsResponse(
        srno: json["srno"] ?? "",
        ticketNumber: json["ticketNumber"] ?? "",
        createdBy: json["createdBy"] ?? "",
        createdTime: json["createdTime"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "srno": srno ?? 0,
        "ticketNumber": ticketNumber ?? "",
        "createdBy": createdBy ?? "",
        "createdTime": createdTime ?? "",
      };
}
