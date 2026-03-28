// To parse this JSON data, do
//
//     final ticketDetailsModel = ticketDetailsModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsModel ticketDetailsModelFromJson(String str) =>
    TicketDetailsModel.fromJson(json.decode(str));

String ticketDetailsModelToJson(TicketDetailsModel data) =>
    json.encode(data.toJson());

class TicketDetailsModel {
  String ticketNumber;
  String problem;
  String startTime;
  String endTime;
  int expectedTat;
  String atmNo;
  String address;
  int mtdUptime;
  String cra;
  List<VendorDetail> vendorDetails;
  String bankAccount;
  String subcallType;
  final String? etaDateTime;
  dynamic etaTimeout;
  int travelEta;
  String owner;

  TicketDetailsModel({
    required this.ticketNumber,
    required this.problem,
    required this.startTime,
    required this.endTime,
    required this.expectedTat,
    required this.atmNo,
    required this.address,
    required this.mtdUptime,
    required this.cra,
    required this.vendorDetails,
    required this.bankAccount,
    required this.subcallType,
    required this.etaDateTime,
    required this.etaTimeout,
    required this.travelEta,
    required this.owner,
  });

  factory TicketDetailsModel.fromJson(Map<String, dynamic> json) =>
      TicketDetailsModel(
        ticketNumber: json["ticketNumber"],
        problem: json["problem"],
        startTime: json["startTime"],
        endTime: json["endTime"],
        expectedTat: json["expectedTat"],
        atmNo: json["atmNo"],
        address: json["address"],
        mtdUptime: json["mtdUptime"],
        cra: json["cra"],
        vendorDetails: List<VendorDetail>.from(
            json["vendorDetails"].map((x) => VendorDetail.fromJson(x))),
        bankAccount: json["bankAccount"],
        subcallType: json["subcallType"],
        etaDateTime: json['etaDateTime'] ?? "",
        etaTimeout: json["etaTimeout"] ?? "",
        travelEta: json["travelEta"],
        owner: json["owner"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "ticketNumber": ticketNumber,
        "problem": problem,
        "startTime": startTime,
        "endTime": endTime,
        "expectedTat": expectedTat,
        "atmNo": atmNo,
        "address": address,
        "mtdUptime": mtdUptime,
        "cra": cra,
        "vendorDetails":
            List<dynamic>.from(vendorDetails.map((x) => x.toJson())),
        "bankAccount": bankAccount,
        "subcallType": subcallType,
        "etaDateTime": etaDateTime ?? "",
        "etaTimeout": etaTimeout,
        "travelEta": travelEta,
        "owner": owner,
      };
}

class VendorDetail {
  String type;
  String name;

  VendorDetail({
    required this.type,
    required this.name,
  });

  factory VendorDetail.fromJson(Map<String, dynamic> json) => VendorDetail(
        type: json["type"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "name": name,
      };
}
