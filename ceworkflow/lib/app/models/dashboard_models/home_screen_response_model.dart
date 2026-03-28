// To parse this JSON data, do
//
//     final homeScreenResponse = homeScreenResponseFromJson(jsonString);

import 'dart:convert';

HomeScreenResponse homeScreenResponseFromJson(dynamic str) =>
    HomeScreenResponse.fromJson(str);

String homeScreenResponseToJson(HomeScreenResponse data) =>
    json.encode(data.toJson());

class HomeScreenResponse {
  CurrentUptime? currentUptime;
  AtmStatusDto? atmStatusDto;
  TargetMtd? targetMtd;
  List<DownCallListElement>? downCallList;
  List<SiteVisitList>? siteVisitList;
  List<DownCallListElement>? timedOutList;
  List<DownCallListElement>? updatedList;
  List<AtmCashIndentList>? atmCashIndentList;

  HomeScreenResponse({
    this.currentUptime,
    this.atmStatusDto,
    this.targetMtd,
    this.downCallList,
    this.siteVisitList,
    this.timedOutList,
    this.updatedList,
    this.atmCashIndentList,
  });

  factory HomeScreenResponse.fromJson(Map<String, dynamic> json) =>
      HomeScreenResponse(
        currentUptime: json["currentUptime"] == null
            ? null
            : CurrentUptime.fromJson(json["currentUptime"]),
        atmStatusDto: json["atmStatusDto"] == null
            ? null
            : AtmStatusDto.fromJson(json["atmStatusDto"]),
        targetMtd: json["targetMtd"] == null
            ? null
            : TargetMtd.fromJson(json["targetMtd"]),
        downCallList: json["downCallList"] == null
            ? []
            : List<DownCallListElement>.from(json["downCallList"]!
                .map((x) => DownCallListElement.fromJson(x))),
        siteVisitList: json["siteVisitList"] == null
            ? []
            : List<SiteVisitList>.from(
                json["siteVisitList"]!.map((x) => SiteVisitList.fromJson(x))),
        timedOutList: json["timedOutList"] == null
            ? []
            : List<DownCallListElement>.from(json["timedOutList"]!
                .map((x) => DownCallListElement.fromJson(x))),
        updatedList: json["updatedList"] == null
            ? []
            : List<DownCallListElement>.from(json["updatedList"]!
            .map((x) => DownCallListElement.fromJson(x))),
        atmCashIndentList: json["atmCashIndentList"] == null
            ? []
            : List<AtmCashIndentList>.from(json["atmCashIndentList"]!
                .map((x) => AtmCashIndentList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "currentUptime": currentUptime?.toJson(),
        "atmStatusDto": atmStatusDto?.toJson(),
        "targetMtd": targetMtd?.toJson(),
        "downCallList": downCallList == null
            ? []
            : List<dynamic>.from(downCallList!.map((x) => x.toJson())),
        "siteVisitList": siteVisitList == null
            ? []
            : List<dynamic>.from(siteVisitList!.map((x) => x.toJson())),
        "timedOutList": timedOutList == null
            ? []
            : List<dynamic>.from(timedOutList!.map((x) => x.toJson())),
        "updatedList": updatedList == null
            ? []
            : List<dynamic>.from(updatedList!.map((x) => x.toJson())),
        "atmCashIndentList": atmCashIndentList == null
            ? []
            : List<dynamic>.from(atmCashIndentList!.map((x) => x.toJson())),
      };
}

class AtmCashIndentList {
  int? srNo;
  String? atmCode;
  String? account;
  String? cashFillDate;
  String? indentTotal;
  String? cra;

  AtmCashIndentList({
    this.srNo,
    this.atmCode,
    this.account,
    this.cashFillDate,
    this.indentTotal,
    this.cra,
  });

  factory AtmCashIndentList.fromJson(Map<String, dynamic> json) =>
      AtmCashIndentList(
        srNo: json["srNo"],
        atmCode: json["atmCode"],
        account: json["account"],
        cashFillDate: json["cashFillDate"] ?? "",
        indentTotal: json["indentTotal"],
        cra: json["cra"],
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "atmCode": atmCode,
        "account": account,
        "cashFillDate":cashFillDate,
        "indentTotal": indentTotal,
        "cra": cra,
      };
}

class AtmStatusDto {
  int? upAtmCount;
  int? downAtmCount;
  String? remarks;

  AtmStatusDto({
    this.upAtmCount,
    this.downAtmCount,
    this.remarks,
  });

  factory AtmStatusDto.fromJson(Map<String, dynamic> json) => AtmStatusDto(
        upAtmCount: json["upAtmCount"],
        downAtmCount: json["downAtmCount"],
        remarks: json["remarks"],
      );

  Map<String, dynamic> toJson() => {
        "upAtmCount": upAtmCount,
        "downAtmCount": downAtmCount,
        "remarks": remarks,
      };
}

class CurrentUptime {
  String? lastUpdated;
  String? uptime;
  int? atmCount;
  String? remarks;

  CurrentUptime({
    this.lastUpdated,
    this.uptime,
    this.atmCount,
    this.remarks,
  });

  factory CurrentUptime.fromJson(Map<String, dynamic> json) => CurrentUptime(
        lastUpdated: json["lastUpdated"],
        uptime: json["uptime"],
        atmCount: json["atmCount"],
        remarks: json["remarks"],
      );

  Map<String, dynamic> toJson() => {
        "lastUpdated": lastUpdated,
        "uptime": uptime,
        "atmCount": atmCount,
        "remarks": remarks,
      };
}

class DownCallListElement {
  String? atmId;
  String? ticketNumber;
  String? bank;
  String? siteName;
  String? owner;
  String? subcall;
  String? vendor;
  String? error;
  String? downTime;
  double? priorityScore;
  String? eventGroup;
  int? isBreakdown;
  int? isUpdated;
  int? isTimedOut;
  int? isTravelling;
  dynamic travelTime;
  int? travelEta;
  int? downCall;
  String? etaDateTime;
  String? etaTimeout;
  int? flagStatus;
  String? flagStatusInsertTime;
  String? createdDate;
  bool? updateEnable;

  DownCallListElement({
    this.atmId,
    this.ticketNumber,
    this.bank,
    this.siteName,
    this.owner,
    this.subcall,
    this.vendor,
    this.error,
    this.downTime,
    this.priorityScore,
    this.eventGroup,
    this.isBreakdown,
    this.isUpdated,
    this.isTimedOut,
    this.isTravelling,
    this.travelTime,
    this.travelEta,
    this.downCall,
    this.etaDateTime,
    this.etaTimeout,
    this.flagStatus,
    this.flagStatusInsertTime,
    this.createdDate,
    this.updateEnable,
  });

  factory DownCallListElement.fromJson(Map<String, dynamic> json) =>
      DownCallListElement(
        atmId: json["atmId"] ?? "",
        ticketNumber: json["ticketNumber"] ?? "",
        bank: json["bank"] ?? "",
        siteName: json["siteName"] ?? "",
        owner: json["owner"] ?? "",
        subcall: json["subcall"] ?? "",
        vendor: json["vendor"] ?? "",
        error: json["error"] ?? "",
        downTime: json["downTime"] ?? "",
        priorityScore: json["priorityScore"] ?? "",
        eventGroup: json["eventGroup"] ?? "",
        isBreakdown: json["isBreakdown"] ?? "",
        isUpdated: json["isUpdated"] ?? "",
        isTimedOut: json["isTimedOut"] ?? "",
        isTravelling: json["isTravelling"] ?? "",
        travelTime: json["travelTime"] ?? "",
        travelEta: json["travelEta"] ?? "",
        downCall: json["downCall"] ?? "",
        etaDateTime: json["etaDateTime"] ?? "",
        etaTimeout: json["etaTimeout"] ?? "",
        flagStatus: json["flagStatus"] ?? "",
        flagStatusInsertTime: json["flagStatusInsertTime"] ?? "",
        createdDate: json["createdDate"] ?? "",
        updateEnable: json["updateEnable"] ?? true,
      );

  Map<String, dynamic> toJson() => {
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
        "flagStatus": flagStatus,
        "flagStatusInsertTime": flagStatusInsertTime,
        "createdDate": createdDate,
        "updateEnable": updateEnable,
      };
}

class SiteVisitList {
  int? srNo;
  String? ticketNumber;
  String? visitType;
  String? siteCode;
  String? siteDesc;
  DateTime? endDate;
  DateTime? startDate;

  SiteVisitList({
    this.srNo,
    this.ticketNumber,
    this.visitType,
    this.siteCode,
    this.siteDesc,
    this.endDate,
    this.startDate,
  });

  factory SiteVisitList.fromJson(Map<String, dynamic> json) => SiteVisitList(
        srNo: json["srNo"],
        ticketNumber: json["ticketNumber"],
        visitType: json["visitType"],
        siteCode: json["siteCode"],
        siteDesc: json["siteDesc"],
        endDate:
            json["endDate"] == null ? null : DateTime.parse(json["endDate"]),
        startDate: json["startDate"] == null
            ? null
            : DateTime.parse(json["startDate"]),
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "ticketNumber": ticketNumber,
        "visitType": visitType,
        "siteCode": siteCode,
        "siteDesc": siteDesc,
        "endDate":
            "${endDate!.year.toString().padLeft(4, '0')}-${endDate!.month.toString().padLeft(2, '0')}-${endDate!.day.toString().padLeft(2, '0')}",
        "startDate":
            "${startDate!.year.toString().padLeft(4, '0')}-${startDate!.month.toString().padLeft(2, '0')}-${startDate!.day.toString().padLeft(2, '0')}",
      };
}

class TargetMtd {
  double? uptimePer;
  double? uptimeTargetPer;
  double? differenceUptimePer;
  int? transactionCount;
  int? transactionTarget;
  double? differenceTransactionPer;

  TargetMtd({
    this.uptimePer,
    this.uptimeTargetPer,
    this.differenceUptimePer,
    this.transactionCount,
    this.transactionTarget,
    this.differenceTransactionPer,
  });

  factory TargetMtd.fromJson(Map<String, dynamic> json) => TargetMtd(
        uptimePer: json["uptimePer"]?.toDouble(),
        uptimeTargetPer: json["uptimeTargetPer"]?.toDouble(),
        differenceUptimePer: json["differenceUptimePer"],
        transactionCount: json["transactionCount"],
        transactionTarget: json["transactionTarget"],
        differenceTransactionPer: json["differenceTransactionPer"],
      );

  Map<String, dynamic> toJson() => {
        "uptimePer": uptimePer,
        "uptimeTargetPer": uptimeTargetPer,
        "differenceUptimePer": differenceUptimePer,
        "transactionCount": transactionCount,
        "transactionTarget": transactionTarget,
        "differenceTransactionPer": differenceTransactionPer,
      };
}
