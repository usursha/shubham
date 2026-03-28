// To parse this JSON data, do
//
//     final ticketArchiveDropdownListRequestModel = ticketArchiveDropdownListRequestModelFromJson(jsonString);

import 'dart:convert';

TicketArchiveDropdownListRequestModel
    ticketArchiveDropdownListRequestModelFromJson(String str) =>
        TicketArchiveDropdownListRequestModel.fromJson(json.decode(str));

String ticketArchiveDropdownListRequestModelToJson(
        TicketArchiveDropdownListRequestModel data) =>
    json.encode(data.toJson());

class TicketArchiveDropdownListRequestModel {
  String bankname;
  String atmcode;
  String ticketNumber;
  String ceUserId;

  TicketArchiveDropdownListRequestModel({
    required this.bankname,
    required this.atmcode,
    required this.ticketNumber,
    required this.ceUserId,
  });

  factory TicketArchiveDropdownListRequestModel.fromJson(
          Map<String, dynamic> json) =>
      TicketArchiveDropdownListRequestModel(
        bankname: json["bankname"],
        atmcode: json["atmcode"],
        ticketNumber: json["ticketNumber"],
        ceUserId: json["ceUserId"],
      );

  Map<String, dynamic> toJson() => {
        "bankname": bankname,
        "atmcode": atmcode,
        "ticketNumber": ticketNumber,
        "ceUserId": ceUserId,
      };
}
