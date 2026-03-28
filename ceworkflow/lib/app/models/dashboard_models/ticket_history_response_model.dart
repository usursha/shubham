// To parse this JSON data, do
//
//     final ticketHistoryResponseModel = ticketHistoryResponseModelFromJson(jsonString);

import 'dart:convert';

TicketHistoryResponseModel ticketHistoryResponseModelFromJson(String str) => TicketHistoryResponseModel.fromJson(json.decode(str));

String ticketHistoryResponseModelToJson(TicketHistoryResponseModel data) => json.encode(data.toJson());

class TicketHistoryResponseModel {
  TabModel data;

  TicketHistoryResponseModel({
    required this.data,
  });

  factory TicketHistoryResponseModel.fromJson(Map<String, dynamic> json) => TicketHistoryResponseModel(
    data: TabModel.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
  };
}

class TabModel {
  int totalCount;
  List<TabData> tabData;

  TabModel({
    required this.totalCount,
    required this.tabData,
  });

  factory TabModel.fromJson(Map<String, dynamic> json) => TabModel(
    totalCount: json["total_count"],
    tabData: List<TabData>.from(json["tab_data"].map((x) => TabData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total_count": totalCount,
    "tab_data": List<dynamic>.from(tabData.map((x) => x.toJson())),
  };
}

class TabData {
  String tabName;
  int tabCount;
  List<TicketData> ticketData;

  TabData({
    required this.tabName,
    required this.tabCount,
    required this.ticketData,
  });

  factory TabData.fromJson(Map<String, dynamic> json) => TabData(
    tabName: json["tab_name"],
    tabCount: json["tab_count"],
    ticketData: List<TicketData>.from(json["ticket_data"].map((x) => TicketData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "tab_name": tabName,
    "tab_count": tabCount,
    "ticket_data": List<dynamic>.from(ticketData.map((x) => x.toJson())),
  };
}

class TicketData {
  String date;
  List<Ticket> data;

  TicketData({
    required this.date,
    required this.data,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) => TicketData(
    date: json["date"],
    data: List<Ticket>.from(json["data"].map((x) => Ticket.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "date": date,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Ticket {
  String? requestid;
  String? atmId;
  String? ticketNumber;
  String? bank;
  String? siteName;
  String? owner;
  String? subcall;
  String? vendor;
  String? error;
  String? downTime;
  dynamic priorityScore;
  String eventGroup;
  int? isBreakdown;
  int? isUpdated;
  int? isTimedOut;
  int? isTravelling;
  String? travelTime;
  int? travelEta;
  int? downCall;
  String? etaDateTime;
  String? etaTimeout;
  String? closeDate;
  int flagStatus;
  dynamic flagStatusInsertTime;
  String? color;
  String createdDate;

  Ticket({
    required this.requestid,
    required this.atmId,
    required this.ticketNumber,
    required this.bank,
    required this.siteName,
    required this.owner,
    required this.subcall,
    required this.vendor,
    required this.error,
    required this.downTime,
    required this.priorityScore,
    required this.eventGroup,
    required this.isBreakdown,
    required this.isUpdated,
    required this.isTimedOut,
    required this.isTravelling,
    required this.travelTime,
    required this.travelEta,
    required this.downCall,
    required this.etaDateTime,
    required this.etaTimeout,
    required this.closeDate,
    required this.flagStatus,
    required this.flagStatusInsertTime,
    required this.color,
    required this.createdDate,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) => Ticket(
    requestid: json["requestid"],
    atmId: json["atmId"],
    ticketNumber: json["ticketNumber"],
    bank: json["bank"],
    siteName: json["siteName"],
    owner: json["owner"],
    subcall: json["subcall"],
    vendor: json["vendor"],
    error: json["error"],
    downTime: json["downTime"],
    priorityScore: json["priorityScore"],
    eventGroup: json["eventGroup"],
    isBreakdown: json["isBreakdown"],
    isUpdated: json["isUpdated"],
    isTimedOut: json["isTimedOut"],
    isTravelling: json["isTravelling"],
    travelTime: json["travelTime"],
    travelEta: json["travelEta"],
    downCall: json["downCall"],
    etaDateTime: json["etaDateTime"],
    etaTimeout: json["etaTimeout"],
    closeDate: json["closeDate"],
    flagStatus: json["flagStatus"],
    flagStatusInsertTime: json["flagStatusInsertTime"],
    color: json["color"],
    createdDate: json["createdDate"],
  );

  Map<String, dynamic> toJson() => {
    "requestid": requestid,
    "atmId": atmId,
    "ticketNumber": ticketNumber,
    "bank": bank,
    "siteName": siteName,
    "owner": owner,
    "subcall": subcall,
    "vendor": vendor,
    "error": error,
    "downTime": downTime,
    "priorityScore": priorityScore,
    "eventGroup": eventGroup,
    "isBreakdown": isBreakdown,
    "isUpdated": isUpdated,
    "isTimedOut": isTimedOut,
    "isTravelling": isTravelling,
    "travelTime": travelTime,
    "travelEta": travelEta,
    "downCall": downCall,
    "etaDateTime": etaDateTime,
    "etaTimeout": etaTimeout,
    "closeDate": closeDate,
    "flagStatus": flagStatus,
    "flagStatusInsertTime": flagStatusInsertTime,
    "color": color,
    "createdDate": createdDate,
  };
}
