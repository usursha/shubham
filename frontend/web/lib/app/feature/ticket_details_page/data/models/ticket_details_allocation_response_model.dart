// To parse this JSON data, do
//
//     final ticketDetailsAllocationResponseModel = ticketDetailsAllocationResponseModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsAllocationResponseModel
    ticketDetailsAllocationResponseModelFromJson(String str) =>
        TicketDetailsAllocationResponseModel.fromJson(json.decode(str));

String ticketDetailsAllocationResponseModelToJson(
        TicketDetailsAllocationResponseModel data) =>
    json.encode(data.toJson());

class TicketDetailsAllocationResponseModel {
  dynamic id;
  List<TicketAllocation> ticketAllocation;

  TicketDetailsAllocationResponseModel({
    required this.id,
    required this.ticketAllocation,
  });

  factory TicketDetailsAllocationResponseModel.fromJson(
          Map<String, dynamic> json) =>
      TicketDetailsAllocationResponseModel(
        id: json["id"],
        ticketAllocation: List<TicketAllocation>.from(
            json["ticketAllocation"].map((x) => TicketAllocation.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ticketAllocation":
            List<dynamic>.from(ticketAllocation.map((x) => x.toJson())),
      };
}

class TicketAllocation {
  dynamic id;
  String date;
  List<Allocation> allocations;

  TicketAllocation({
    required this.id,
    required this.date,
    required this.allocations,
  });

  factory TicketAllocation.fromJson(Map<String, dynamic> json) =>
      TicketAllocation(
        id: json["id"],
        date: json["date"],
        allocations: List<Allocation>.from(
            json["allocations"].map((x) => Allocation.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "date": date,
        "allocations": List<dynamic>.from(allocations.map((x) => x.toJson())),
      };
}

class Allocation {
  int srno;
  String finalAllocationType;
  String createdDate;
  String createfilter;
  String allocationOwner;
  String subcallType;
  String followUp;
  String status;

  Allocation({
    required this.srno,
    required this.finalAllocationType,
    required this.createdDate,
    required this.createfilter,
    required this.allocationOwner,
    required this.subcallType,
    required this.followUp,
    required this.status,
  });

  factory Allocation.fromJson(Map<String, dynamic> json) => Allocation(
        srno: json["srno"],
        finalAllocationType: json["final_allocation_type"],
        createdDate: json["created_date"],
        createfilter: json["createfilter"],
        allocationOwner: json["allocation_owner"],
        subcallType: json["subcall_type"],
        followUp: json["follow_up"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "final_allocation_type": finalAllocationType,
        "created_date": createdDate,
        "createfilter": createfilter,
        "allocation_owner": allocationOwner,
        "subcall_type": subcallType,
        "follow_up": followUp,
        "status": status,
      };
}
