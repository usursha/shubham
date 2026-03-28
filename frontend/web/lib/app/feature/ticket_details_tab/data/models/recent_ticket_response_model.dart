// To parse this JSON data, do
//
//     final recentTicketsResponseModel = recentTicketsResponseModelFromJson(jsonString);

import 'dart:convert';

RecentTicketsResponseModel recentTicketsResponseModelFromJson(String str) =>
    RecentTicketsResponseModel.fromJson(json.decode(str));

String recentTicketsResponseModelToJson(RecentTicketsResponseModel data) =>
    json.encode(data.toJson());

class RecentTicketsResponseModel {
  dynamic id;
  int count;
  List<RecentTicketsResponseModelData> data;

  RecentTicketsResponseModel({
    required this.id,
    required this.count,
    required this.data,
  });

  factory RecentTicketsResponseModel.fromJson(Map<String, dynamic> json) =>
      RecentTicketsResponseModel(
        id: json["id"],
        count: json["count"],
        data: List<RecentTicketsResponseModelData>.from(json["data"]
            .map((x) => RecentTicketsResponseModelData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "count": count,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class RecentTicketsResponseModelData {
  String name;
  int count;
  List<RecentTicketList> flagedTickets;
  List<RecentTicketList> openTickets;

  RecentTicketsResponseModelData({
    required this.name,
    required this.count,
    required this.flagedTickets,
    required this.openTickets,
  });

  factory RecentTicketsResponseModelData.fromJson(Map<String, dynamic> json) =>
      RecentTicketsResponseModelData(
        name: json["name"],
        count: json["count"],
        flagedTickets: List<RecentTicketList>.from(
            json["flagedTickets"].map((x) => RecentTicketList.fromJson(x))),
        openTickets: List<RecentTicketList>.from(
            json["openTickets"].map((x) => RecentTicketList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "count": count,
        "flagedTickets":
            List<dynamic>.from(flagedTickets.map((x) => x.toJson())),
        "openTickets": List<dynamic>.from(openTickets.map((x) => x.toJson())),
      };
}

class RecentTicketList {
  String date;
  List<FlagedTicketData> data;

  RecentTicketList({
    required this.date,
    required this.data,
  });

  factory RecentTicketList.fromJson(Map<String, dynamic> json) =>
      RecentTicketList(
        date: json["date"],
        data: List<FlagedTicketData>.from(
            json["data"].map((x) => FlagedTicketData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class FlagedTicketData {
  String requestid;
  String atmId;
  String ticketNumber;
  String bank;
  String siteName;
  String owner;
  String subcall;
  String vendor;
  String error;
  String downTime;
  int priorityScore;
  String eventGroup;
  int isBreakdown;
  int isUpdated;
  int isTimedOut;
  int isTravelling;
  dynamic travelTime;
  int? travelEta;
  int downCall;
  String etaDateTime;
  String etaTimeout;
  dynamic closeDate;
  int flagStatus;
  DateTime? flagStatusInsertTime;
  TicketColor color;
  String ceName;
  String createdDate;
  dynamic synergyStatus;

  FlagedTicketData({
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
    required this.ceName,
    required this.createdDate,
    required this.synergyStatus,
  });

  factory FlagedTicketData.fromJson(Map<String, dynamic> json) =>
      FlagedTicketData(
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
        flagStatusInsertTime: json["flagStatusInsertTime"] == null
            ? null
            : DateTime.parse(json["flagStatusInsertTime"]),
        color: TicketColor.fromJson(json["color"]),
        ceName: json["ceName"],
        createdDate: json["createdDate"],
        synergyStatus: json["synergyStatus"],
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
        "flagStatusInsertTime": flagStatusInsertTime?.toIso8601String(),
        "color": color.toJson(),
        "ceName": ceName,
        "createdDate": createdDate,
        "synergyStatus": synergyStatus,
      };
}

class TicketColor {
  String border;
  String fill;

  TicketColor({
    required this.border,
    required this.fill,
  });

  factory TicketColor.fromJson(Map<String, dynamic> json) => TicketColor(
        border: json["border"],
        fill: json["fill"],
      );

  Map<String, dynamic> toJson() => {
        "border": border,
        "fill": fill,
      };
}
