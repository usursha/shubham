// To parse this JSON data, do
//
//     final ticketArchiveDropdownListResponseModel = ticketArchiveDropdownListResponseModelFromJson(jsonString);

import 'dart:convert';

TicketArchiveDropdownListResponseModel
    ticketArchiveDropdownListResponseModelFromJson(String str) =>
        TicketArchiveDropdownListResponseModel.fromJson(json.decode(str));

String ticketArchiveDropdownListResponseModelToJson(
        TicketArchiveDropdownListResponseModel data) =>
    json.encode(data.toJson());

class TicketArchiveDropdownListResponseModel {
  List<String> bankName;
  List<String> atmId;
  List<String> ticketNumber;
  List<String> channelExecutive;

  TicketArchiveDropdownListResponseModel({
    required this.bankName,
    required this.atmId,
    required this.ticketNumber,
    required this.channelExecutive,
  });

  factory TicketArchiveDropdownListResponseModel.fromJson(
          Map<String, dynamic> json) =>
      TicketArchiveDropdownListResponseModel(
        bankName: List<String>.from(json["bankName"].map((x) => x)),
        atmId: List<String>.from(json["atmId"].map((x) => x)),
        ticketNumber: List<String>.from(json["ticketNumber"].map((x) => x)),
        channelExecutive:
            List<String>.from(json["channelExecutive"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "bankName": List<dynamic>.from(bankName.map((x) => x)),
        "atmId": List<dynamic>.from(atmId.map((x) => x)),
        "ticketNumber": List<dynamic>.from(ticketNumber.map((x) => x)),
        "channelExecutive": List<dynamic>.from(channelExecutive.map((x) => x)),
      };
}
