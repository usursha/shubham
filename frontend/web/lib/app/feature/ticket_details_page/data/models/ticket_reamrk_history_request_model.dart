// To parse this JSON data, do
//
//     final ticketRemarkHistoryRequestModel = ticketRemarkHistoryRequestModelFromJson(jsonString);

import 'dart:convert';

TicketRemarkHistoryRequestModel ticketRemarkHistoryRequestModelFromJson(
        String str) =>
    TicketRemarkHistoryRequestModel.fromJson(json.decode(str));

String ticketRemarkHistoryRequestModelToJson(
        TicketRemarkHistoryRequestModel data) =>
    json.encode(data.toJson());

class TicketRemarkHistoryRequestModel {
  String atmid;
  String ticketno;
  int pageNumber;
  int pageSize;

  TicketRemarkHistoryRequestModel({
    required this.atmid,
    required this.ticketno,
    required this.pageNumber,
    required this.pageSize,
  });

  factory TicketRemarkHistoryRequestModel.fromJson(Map<String, dynamic> json) =>
      TicketRemarkHistoryRequestModel(
        atmid: json["atmid"],
        ticketno: json["ticketno"],
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
      );

  Map<String, dynamic> toJson() => {
        "atmid": atmid,
        "ticketno": ticketno,
        "pageNumber": pageNumber,
        "pageSize": pageSize,
      };
}
