// To parse this JSON data, do
//
//     final nTicketHistoryRequestModel = nTicketHistoryRequestModelFromJson(jsonString);

import 'dart:convert';

NTicketHistoryRequestModel nTicketHistoryRequestModelFromJson(String str) =>
    NTicketHistoryRequestModel.fromJson(json.decode(str));

String nTicketHistoryRequestModelToJson(NTicketHistoryRequestModel data) =>
    json.encode(data.toJson());

class NTicketHistoryRequestModel {
  String atmid;
  int nticket;

  NTicketHistoryRequestModel({
    required this.atmid,
    required this.nticket,
  });

  factory NTicketHistoryRequestModel.fromJson(Map<String, dynamic> json) =>
      NTicketHistoryRequestModel(
        atmid: json["atmid"],
        nticket: json["nticket"],
      );

  Map<String, dynamic> toJson() => {
        "atmid": atmid,
        "nticket": nticket,
      };
}
