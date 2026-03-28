// To parse this JSON data, do
//
//     final assignedAtmDetailsResponse = assignedAtmDetailsResponseFromJson(jsonString);

import 'dart:convert';

AssignedAtmDetailsResponse assignedAtmDetailsResponseFromJson(dynamic str) =>
    AssignedAtmDetailsResponse.fromJson(str);

String assignedAtmDetailsResponseToJson(AssignedAtmDetailsResponse data) =>
    json.encode(data.toJson());

class AssignedAtmDetailsResponse {
  String? atmId;
  String? address;
  dynamic mtdUptime;
  String? lastestticketNo;
  String? lastVisited;
  int? isBreakdownCount;
  String? machineMaxDowntime;
  TicketCategoryCount? ticketCategoryCount;
  List<TicketHistory>? ticketHistories;

  AssignedAtmDetailsResponse({
    this.atmId,
    this.address,
    this.mtdUptime,
    this.lastestticketNo,
    this.lastVisited,
    this.isBreakdownCount,
    this.machineMaxDowntime,
    this.ticketCategoryCount,
    this.ticketHistories,
  });

  factory AssignedAtmDetailsResponse.fromJson(Map<String, dynamic> json) =>
      AssignedAtmDetailsResponse(
        atmId: json["atmId"],
        address: json["address"],
        mtdUptime: json["mtdUptime"],
        lastestticketNo: json["lastestticketNo"],
        lastVisited: json["lastVisited"],
        isBreakdownCount: json["isBreakdownCount"],
        machineMaxDowntime: json["machineMaxDowntime"],
        ticketCategoryCount: json["ticketCategoryCount"] == null
            ? null
            : TicketCategoryCount.fromJson(json["ticketCategoryCount"]),
        ticketHistories: json["ticketHistories"] == null
            ? []
            : List<TicketHistory>.from(
                json["ticketHistories"]!.map((x) => TicketHistory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "address": address,
        "mtdUptime": mtdUptime,
        "lastestticketNo": lastestticketNo,
        "lastVisited": lastVisited,
        "isBreakdownCount": isBreakdownCount,
        "machineMaxDowntime": machineMaxDowntime,
        "ticketCategoryCount": ticketCategoryCount?.toJson(),
        "ticketHistories": ticketHistories == null
            ? []
            : List<dynamic>.from(ticketHistories!.map((x) => x.toJson())),
      };
}

class TicketCategoryCount {
  int? total;
  int? cash;
  int? communication;
  int? hardwareFault;
  int? supervisory;
  int? others;

  TicketCategoryCount({
    this.total,
    this.cash,
    this.communication,
    this.hardwareFault,
    this.supervisory,
    this.others,
  });

  factory TicketCategoryCount.fromJson(Map<String, dynamic> json) =>
      TicketCategoryCount(
        total: json["total"],
        cash: json["cash"],
        communication: json["communication"],
        hardwareFault: json["hardwareFault"],
        supervisory: json["supervisory"],
        others: json["others"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
        "cash": cash,
        "communication": communication,
        "hardwareFault": hardwareFault,
        "supervisory": supervisory,
        "others": others,
      };
}

class TicketHistory {
  String? atmId;
  String? ticketNumber;
  String? owner;
  String? issue;
  String? calldate;
  String? downTime;

  TicketHistory({
    this.atmId,
    this.ticketNumber,
    this.owner,
    this.issue,
    this.calldate,
    this.downTime,
  });

  factory TicketHistory.fromJson(Map<String, dynamic> json) => TicketHistory(
        atmId: json["atmId"],
        ticketNumber: json["ticketNumber"],
        owner: json["owner"],
        issue: json["issue"],
        calldate: json["calldate"],
        downTime: json["downTime"],
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "ticketNumber": ticketNumber,
        "owner": owner,
        "issue": issue,
        "calldate": calldate,
        "downTime": downTime,
      };
}
