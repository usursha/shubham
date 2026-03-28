// To parse this JSON data, do
//
//     final ticketAllocationDetailsResponseModel = ticketAllocationDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

TicketAllocationDetailsResponseModel
    ticketAllocationDetailsResponseModelFromJson(String str) =>
        TicketAllocationDetailsResponseModel.fromJson(json.decode(str));

String ticketAllocationDetailsResponseModelToJson(
        TicketAllocationDetailsResponseModel data) =>
    json.encode(data.toJson());

class TicketAllocationDetailsResponseModel {
  int responseCode;
  String message;
  List<Datum> data;

  TicketAllocationDetailsResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory TicketAllocationDetailsResponseModel.fromJson(
          Map<String, dynamic> json) =>
      TicketAllocationDetailsResponseModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  int srno;
  String allocationType;
  String createdDate;
  String allocationOwner;
  String subcallType;
  String followUp;
  String status;

  Datum({
    required this.srno,
    required this.allocationType,
    required this.createdDate,
    required this.allocationOwner,
    required this.subcallType,
    required this.followUp,
    required this.status,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        srno: json["srno"],
        allocationType: json["allocation_type"],
        createdDate: json["created_date"],
        allocationOwner: json["allocation_owner"],
        subcallType: json["subcall_type"],
        followUp: json["follow_up"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "allocation_type": allocationType,
        "created_date": createdDate,
        "allocation_owner": allocationOwner,
        "subcall_type": subcallType,
        "follow_up": followUp,
        "status": status,
      };
}
