// To parse this JSON data, do
//
//     final getAllTicketModel = getAllTicketModelFromJson(jsonString);

import 'dart:convert';

GetAllTicketModel getAllTicketModelFromJson(String str) =>
    GetAllTicketModel.fromJson(json.decode(str));

String getAllTicketModelToJson(GetAllTicketModel data) =>
    json.encode(data.toJson());

class GetAllTicketModel {
  List<GetAllTicketModelDatum> data;
  String value;

  GetAllTicketModel({required this.data, required this.value});

  factory GetAllTicketModel.fromJson(Map<String, dynamic> json) =>
      GetAllTicketModel(
        data: List<GetAllTicketModelDatum>.from(
            json["data"].map((x) => GetAllTicketModelDatum.fromJson(x))),
        value: '',
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class GetAllTicketModelDatum {
  String name;
  int count;
  List<DatumDatum> data;

  GetAllTicketModelDatum({
    required this.name,
    required this.count,
    required this.data,
  });

  factory GetAllTicketModelDatum.fromJson(Map<String, dynamic> json) =>
      GetAllTicketModelDatum(
        name: json["name"],
        count: json["count"],
        data: List<DatumDatum>.from(
            json["data"].map((x) => DatumDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "count": count,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class DatumDatum {
  String name;
  int count;
  List<FlagedTicket> flagedTickets;
  List<FlagedTicket> otherTickets;

  DatumDatum({
    required this.name,
    required this.count,
    required this.flagedTickets,
    required this.otherTickets,
  });

  factory DatumDatum.fromJson(Map<String, dynamic> json) => DatumDatum(
        name: json["name"],
        count: json["count"],
        flagedTickets: List<FlagedTicket>.from(
            json["flagedTickets"].map((x) => FlagedTicket.fromJson(x))),
        otherTickets: List<FlagedTicket>.from(
            json["otherTickets"].map((x) => FlagedTicket.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "count": count,
        "flagedTickets":
            List<dynamic>.from(flagedTickets.map((x) => x.toJson())),
        "otherTickets": List<dynamic>.from(otherTickets.map((x) => x.toJson())),
      };
}

class FlagedTicket {
  String date;
  List<FlagedTicketDatum> data;

  FlagedTicket({
    required this.date,
    required this.data,
  });

  factory FlagedTicket.fromJson(Map<String, dynamic> json) => FlagedTicket(
        date: json["date"],
        data: List<FlagedTicketDatum>.from(
            json["data"].map((x) => FlagedTicketDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class FlagedTicketDatum {
  String requestId;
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
  dynamic isTravelling;
  dynamic travelTime;
  int? travelEta;
  int downCall;
  String etaDateTime;
  String etaTimeout;
  String createdDate;
  String createdTime;
  String travelHours;
  String ceName;
  dynamic closeDate;
  int flagStatus;
  String flagStatusInsertTime;
  FluffyColor? color;

  FlagedTicketDatum(
      {required this.requestId,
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
      required this.createdTime,
      required this.travelEta,
      required this.downCall,
      required this.etaDateTime,
      required this.etaTimeout,
      required this.createdDate,
      required this.closeDate,
      required this.ceName,
      required this.flagStatus,
      required this.travelHours,
      required this.flagStatusInsertTime,
      required this.color});

  factory FlagedTicketDatum.fromJson(Map<String, dynamic> json) =>
      FlagedTicketDatum(
        requestId: json["requestId"] ?? "",
        atmId: json["atmId"] ?? "",
        ticketNumber: json["ticketNumber"] ?? "",
        bank: json["bank"] ?? "",
        siteName: json["siteName"] ?? "",
        owner: json["owner"] ?? "",
        subcall: json["subcall"] ?? "",
        vendor: json["vendor"] ?? "",
        createdTime: json["createdTime"] ?? "",
        error: json["error"] ?? "",
        downTime: json["downTime"] ?? "",
        priorityScore: json["priorityScore"] ?? 0,
        eventGroup: json["eventGroup"] ?? '',
        isBreakdown: json["isBreakdown"] ?? 0,
        isUpdated: json["isUpdated"] ?? 0,
        isTimedOut: json["isTimedOut"] ?? 0,
        isTravelling: json["isTravelling"] ?? 0,
        travelTime: json["travelTime"] ?? "",
        travelHours: json["travelHours"] ?? "",
        travelEta: json["travelEta"] ?? "",
        downCall: json["downCall"] ?? "",
        etaDateTime: json["etaDateTime"] ?? "",
        etaTimeout: json["etaTimeout"] ?? "",
        createdDate: json["createdDate"] ?? "",
        closeDate: json["closeDate"] ?? "",
        ceName: json["ceName"] ?? "",
        flagStatus: json["flagStatus"] ?? "",
        flagStatusInsertTime: json["flagStatusInsertTime"] ?? "",
        color:
            json["color"] == null ? null : FluffyColor.fromJson(json["color"]),
      );

  Map<String, dynamic> toJson() => {
        "requestId": requestId,
        "atmId": atmId,
        "ticketNumber": ticketNumber,
        "bank": bank,
        "siteName": siteName,
        "owner": owner,
        "subcall": subcall,
        "travelHours": travelHours,
        "vendor": vendor,
        "error": error,
        "downTime": downTime,
        "createdTime": createdTime,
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
        "createdDate": createdDate,
        "closeDate": closeDate,
        "ceName": ceName,
        "flagStatus": flagStatus,
        "flagStatusInsertTime": flagStatusInsertTime,
        "color": color!.toJson(),
      };
}

//
// class OtherTicket {
//   String date;
//   List<OtherTicketDatum> data;
//
//   OtherTicket({
//     required this.date,
//     required this.data,
//   });
//
//   factory OtherTicket.fromJson(Map<String, dynamic> json) => OtherTicket(
//     date: json["date"],
//     data: List<OtherTicketDatum>.from(json["data"].map((x) => OtherTicketDatum.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "date": date,
//     "data": List<dynamic>.from(data.map((x) => x.toJson())),
//   };
// }
//
// class OtherTicketDatum {
//   String requestId;
//   String atmId;
//   String ticketNumber;
//   String bank;
//   String siteName;
//   String owner;
//   String subcall;
//   String vendor;
//   String error;
//   String downTime;
//   int priorityScore;
//   String eventGroup;
//   int isBreakdown;
//   int isUpdated;
//   int isTimedOut;
//   int isTravelling;
//   dynamic travelTime;
//   int travelEta;
//   int downCall;
//   String etaDateTime;
//   String etaTimeout;
//   String createdDate;
//   String ceName;
//   dynamic closeDate;
//   int flagStatus;
//   DateTime? flagStatusInsertTime;
//   FluffyColor color;
//
//   OtherTicketDatum({
//     required this.requestId,
//     required this.atmId,
//     required this.ticketNumber,
//     required this.bank,
//     required this.siteName,
//     required this.owner,
//     required this.subcall,
//     required this.vendor,
//     required this.error,
//     required this.downTime,
//     required this.priorityScore,
//     required this.eventGroup,
//     required this.isBreakdown,
//     required this.isUpdated,
//     required this.isTimedOut,
//     required this.ceName,
//     required this.isTravelling,
//     required this.travelTime,
//     required this.travelEta,
//     required this.downCall,
//     required this.etaDateTime,
//     required this.etaTimeout,
//     required this.createdDate,
//     required this.closeDate,
//     required this.flagStatus,
//     required this.flagStatusInsertTime,
//     required this.color,
//   });
//
//   factory OtherTicketDatum.fromJson(Map<String, dynamic> json) => OtherTicketDatum(
//     requestId: json["requestId"],
//     atmId: json["atmId"],
//     ticketNumber: json["ticketNumber"],
//     bank: json["bank"],
//     siteName: json["siteName"],
//     owner: json["owner"],
//     subcall: json["subcall"],
//     vendor: json["vendor"],
//     error: json["error"],
//     downTime: json["downTime"],
//     priorityScore: json["priorityScore"],
//     eventGroup: json["eventGroup"],
//     isBreakdown: json["isBreakdown"],
//     isUpdated: json["isUpdated"],
//     isTimedOut: json["isTimedOut"],
//     isTravelling: json["isTravelling"],
//     travelTime: json["travelTime"],
//     travelEta: json["travelEta"],
//     downCall: json["downCall"],
//     etaDateTime: json["etaDateTime"],
//     etaTimeout: json["etaTimeout"],
//     createdDate: json["createdDate"],
//     closeDate: json["closeDate"],
//     flagStatus: json["flagStatus"],
//     flagStatusInsertTime: json["flagStatusInsertTime"] == null ? null : DateTime.parse(json["flagStatusInsertTime"]),
//     color: FluffyColor.fromJson(json["color"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "requestId": requestId,
//     "atmId": atmId,
//     "ticketNumber": ticketNumber,
//     "bank": bank,
//     "siteName": siteName,
//     "owner": owner,
//     "subcall": subcall,
//     "vendor": vendor,
//     "error": error,
//     "downTime": downTime,
//     "priorityScore": priorityScore,
//     "eventGroup": eventGroup,
//     "isBreakdown": isBreakdown,
//     "isUpdated": isUpdated,
//     "isTimedOut": isTimedOut,
//     "isTravelling": isTravelling,
//     "travelTime": travelTime,
//     "travelEta": travelEta,
//     "downCall": downCall,
//     "etaDateTime": etaDateTime,
//     "etaTimeout": etaTimeout,
//     "createdDate": createdDate,
//     "closeDate": closeDate,
//     "flagStatus": flagStatus,
//     "flagStatusInsertTime": flagStatusInsertTime?.toIso8601String(),
//     "color": color.toJson(),
//   };
// }
class FluffyColor {
  dynamic border;
  dynamic fill;

  FluffyColor({
    required this.border,
    required this.fill,
  });

  factory FluffyColor.fromJson(Map<String, dynamic> json) => FluffyColor(
        border: json["border"],
        fill: json["fill"],
      );

  Map<String, dynamic> toJson() => {
        "border": border,
        "fill": fill,
      };
}
