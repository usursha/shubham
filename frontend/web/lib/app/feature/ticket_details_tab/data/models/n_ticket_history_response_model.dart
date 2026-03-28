// To parse this JSON data, do
//
//     final nTicketHistoryResponseModel = nTicketHistoryResponseModelFromJson(jsonString);

import 'dart:convert';

NTicketHistoryResponseModel nTicketHistoryResponseModelFromJson(String str) =>
    NTicketHistoryResponseModel.fromJson(json.decode(str));

String nTicketHistoryResponseModelToJson(NTicketHistoryResponseModel data) =>
    json.encode(data.toJson());

class NTicketHistoryResponseModel {
  int responseCode;
  String message;
  NTicketHistoryResponseModelData data;
  dynamic error;
  DateTime timeStamp;

  NTicketHistoryResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
    required this.error,
    required this.timeStamp,
  });

  factory NTicketHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      NTicketHistoryResponseModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: NTicketHistoryResponseModelData.fromJson(json["data"]),
        error: json["error"],
        timeStamp: DateTime.parse(json["timeStamp"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": data.toJson(),
        "error": error,
        "timeStamp": timeStamp.toIso8601String(),
      };
}

class NTicketHistoryResponseModelData {
  TicketHistoryTab data;

  NTicketHistoryResponseModelData({
    required this.data,
  });

  factory NTicketHistoryResponseModelData.fromJson(Map<String, dynamic> json) =>
      NTicketHistoryResponseModelData(
        data: TicketHistoryTab.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data.toJson(),
      };
}

class TicketHistoryTab {
  int totalCount;
  List<TabNamesData> tabData;

  TicketHistoryTab({
    required this.totalCount,
    required this.tabData,
  });

  factory TicketHistoryTab.fromJson(Map<String, dynamic> json) =>
      TicketHistoryTab(
        totalCount: json["total_count"] ?? 0,
        tabData: List<TabNamesData>.from(
            json["tab_data"].map((x) => TabNamesData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "total_count": totalCount,
        "tab_data": List<dynamic>.from(tabData.map((x) => x.toJson())),
      };
}

class TabNamesData {
  String tabName;
  int tabCount;
  List<TicketHistoryData> ticketData;

  TabNamesData({
    required this.tabName,
    required this.tabCount,
    required this.ticketData,
  });

  factory TabNamesData.fromJson(Map<String, dynamic> json) => TabNamesData(
        tabName: json["tab_name"] ?? "",
        tabCount: json["tab_count"] ?? 0,
        ticketData: List<TicketHistoryData>.from(
            json["ticket_data"].map((x) => TicketHistoryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "tab_name": tabName,
        "tab_count": tabCount,
        "ticket_data": List<dynamic>.from(ticketData.map((x) => x.toJson())),
      };
}

class TicketHistoryData {
  String date;
  List<TicketItem> data;

  TicketHistoryData({
    required this.date,
    required this.data,
  });

  factory TicketHistoryData.fromJson(Map<String, dynamic> json) =>
      TicketHistoryData(
        date: json["date"],
        data: List<TicketItem>.from(
            json["data"].map((x) => TicketItem.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class TicketItem {
  dynamic requestid;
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
  int travelEta;
  int downCall;
  String etaDateTime;
  String etaTimeout;
  String closeDate;
  String closeTime;
  int flagStatus;
  dynamic flagStatusInsertTime;
  dynamic color;
  dynamic ceName;
  String createdDate;
  String createdTime;
  dynamic synergyStatus;

  TicketItem({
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
    required this.closeTime,
    required this.flagStatus,
    required this.flagStatusInsertTime,
    required this.color,
    required this.ceName,
    required this.createdDate,
    required this.createdTime,
    required this.synergyStatus,
  });

  factory TicketItem.fromJson(Map<String, dynamic> json) => TicketItem(
        requestid: json["requestid"] ?? "",
        atmId: json["atmId"] ?? "",
        ticketNumber: json["ticketNumber"] ?? "",
        bank: json["bank"] ?? "",
        siteName: json["siteName"] ?? "",
        owner: json["owner"] ?? "",
        subcall: json["subcall"] ?? "",
        vendor: json["vendor"] ?? "",
        error: json["error"] ?? "",
        downTime: json["downTime"] ?? "",
        priorityScore: json["priorityScore"] ?? 0,
        eventGroup: json["eventGroup"] ?? "",
        isBreakdown: json["isBreakdown"] ?? 0,
        isUpdated: json["isUpdated"] ?? 0,
        isTimedOut: json["isTimedOut"] ?? 0,
        isTravelling: json["isTravelling"] ?? 0,
        travelTime: json["travelTime"] ?? 0,
        travelEta: json["travelEta"] ?? 0,
        downCall: json["downCall"] ?? 0,
        etaDateTime: json["etaDateTime"] ?? "",
        etaTimeout: json["etaTimeout"] ?? "",
        closeDate: json["closeDate"] ?? "",
        closeTime: json["closeTime"] ?? "",
        flagStatus: json["flagStatus"] ?? 0,
        flagStatusInsertTime: json["flagStatusInsertTime"] ?? "",
        color: json["color"] ?? '',
        ceName: json["ceName"] ?? "",
        createdDate: json["createdDate"] ?? "",
        createdTime: json["createdTime"] ?? "",
        synergyStatus: json["synergyStatus"] ?? "",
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
        "ceName": ceName,
        "createdDate": createdDate,
        "createdTime": createdTime,
        "synergyStatus": synergyStatus,
      };
}
