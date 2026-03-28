// To parse this JSON data, do
//
//     final ticketDetailsResponseModel = ticketDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsResponseModel ticketDetailsResponseModelFromJson(String str) =>
    TicketDetailsResponseModel.fromJson(json.decode(str));

String ticketDetailsResponseModelToJson(TicketDetailsResponseModel data) =>
    json.encode(data.toJson());

class TicketDetailsResponseModel {
  String ceName;
  String ticketNumber;
  String atmId;
  String createdOn;
  String status;
  String ticketType;
  String downHrs;
  String owner;
  String subcalltype;
  String internalRemarks;
  String latestEtaDateTime;
  String vendor;

  TicketDetailsResponseModel({
    required this.ceName,
    required this.ticketNumber,
    required this.atmId,
    required this.createdOn,
    required this.status,
    required this.ticketType,
    required this.downHrs,
    required this.owner,
    required this.subcalltype,
    required this.internalRemarks,
    required this.latestEtaDateTime,
    required this.vendor,
  });

  factory TicketDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      TicketDetailsResponseModel(
        ceName: json["ceName"] ?? "",
        ticketNumber: json["ticketNumber"] ?? "",
        atmId: json["atmId"] ?? "",
        createdOn: json["createdOn"] ?? "",
        status: json["status"] ?? "",
        ticketType: json["ticketType"] ?? "",
        downHrs: json["downHrs"] ?? "",
        owner: json["owner"] ?? "",
        subcalltype: json["subcalltype"] ?? "",
        internalRemarks: json["internalRemarks"] ?? "",
        latestEtaDateTime: json["latestEtaDateTime"] ?? "",
        vendor: json["vendor"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "ceName": ceName,
        "ticketNumber": ticketNumber,
        "atmId": atmId,
        "createdOn": createdOn,
        "status": status,
        "ticketType": ticketType,
        "downHrs": downHrs,
        "owner": owner,
        "subcalltype": subcalltype,
        "internalRemarks": internalRemarks,
        "latestEtaDateTime": latestEtaDateTime,
        "vendor": vendor,
      };
}
