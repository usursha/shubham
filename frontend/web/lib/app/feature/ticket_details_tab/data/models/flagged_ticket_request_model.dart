// To parse this JSON data, do
//
//     final flaggedTicketRequestModel = flaggedTicketRequestModelFromJson(jsonString);

import 'dart:convert';

FlaggedTicketRequestModel flaggedTicketRequestModelFromJson(String str) =>
    FlaggedTicketRequestModel.fromJson(json.decode(str));

String flaggedTicketRequestModelToJson(FlaggedTicketRequestModel data) =>
    json.encode(data.toJson());

class FlaggedTicketRequestModel {
  String ceUserId;
  String ticketNumber;
  int flagStatus;

  FlaggedTicketRequestModel({
    required this.ceUserId,
    required this.ticketNumber,
    required this.flagStatus,
  });

  factory FlaggedTicketRequestModel.fromJson(Map<String, dynamic> json) =>
      FlaggedTicketRequestModel(
        ceUserId: json["ceUserId"],
        ticketNumber: json["ticketNumber"],
        flagStatus: json["flagStatus"],
      );

  Map<String, dynamic> toJson() => {
        "ceUserId": ceUserId,
        "ticketNumber": ticketNumber,
        "flagStatus": flagStatus,
      };
}
