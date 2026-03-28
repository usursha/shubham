// To parse this JSON data, do
//
//     final ticketHistoryResponseModel = ticketHistoryResponseModelFromJson(jsonString);

import 'dart:convert';

TicketHistoryResponseModel ticketHistoryResponseModelFromJson(String str) =>
    TicketHistoryResponseModel.fromJson(json.decode(str));

String ticketHistoryResponseModelToJson(TicketHistoryResponseModel data) =>
    json.encode(data.toJson());

class TicketHistoryResponseModel {
  int totalCount;
  List<GroupedTicketHistory> groupedTicketHistory;

  TicketHistoryResponseModel({
    required this.totalCount,
    required this.groupedTicketHistory,
  });

  factory TicketHistoryResponseModel.fromJson(Map<String, dynamic> json) =>
      TicketHistoryResponseModel(
        totalCount: json["totalCount"],
        groupedTicketHistory: List<GroupedTicketHistory>.from(
            json["groupedTicketHistory"]
                .map((x) => GroupedTicketHistory.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "totalCount": totalCount,
        "groupedTicketHistory":
            List<dynamic>.from(groupedTicketHistory.map((x) => x.toJson())),
      };
}

class GroupedTicketHistory {
  String date;
  List<TicketHistoryData> ticketData;

  GroupedTicketHistory({
    required this.date,
    required this.ticketData,
  });

  factory GroupedTicketHistory.fromJson(Map<String, dynamic> json) =>
      GroupedTicketHistory(
        date: json["date"],
        ticketData: List<TicketHistoryData>.from(
            json["ticketData"].map((x) => TicketHistoryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "ticketData": List<dynamic>.from(ticketData.map((x) => x.toJson())),
      };
}

class TicketHistoryData {
  dynamic id;
  int rno;
  String ticketNumber;
  String bank;
  String equipmentId;
  String model;
  String atmCategory;
  String atmClassification;
  String callDate;
  String createdDate;
  String callType;
  String subCallType;
  String completionDateWithTime;
  String downtimeInMins;
  String vendor;
  String serviceCode;
  String diagnosis;
  String eventCode;
  String helpdeskName;
  DateTime lastAllocatedTime;
  dynamic lastComment;
  dynamic lastActivity;
  String status;
  dynamic subStatus;
  String ro;
  String site;
  String address;
  String city;
  String locationName;
  String state;
  dynamic nextFollowUp;
  String etaDateTime;
  String owner;
  dynamic customerRemark;
  DateTime insertDate;
  String ceName;
  String remark;
  String atmAddress;
  String siteId;
  String himsTicketStatus;
  String flagStatus;

  TicketHistoryData({
    required this.id,
    required this.rno,
    required this.ticketNumber,
    required this.bank,
    required this.equipmentId,
    required this.model,
    required this.atmCategory,
    required this.atmClassification,
    required this.callDate,
    required this.createdDate,
    required this.callType,
    required this.subCallType,
    required this.completionDateWithTime,
    required this.downtimeInMins,
    required this.vendor,
    required this.serviceCode,
    required this.diagnosis,
    required this.eventCode,
    required this.helpdeskName,
    required this.lastAllocatedTime,
    required this.lastComment,
    required this.lastActivity,
    required this.status,
    required this.subStatus,
    required this.ro,
    required this.site,
    required this.address,
    required this.city,
    required this.locationName,
    required this.state,
    required this.nextFollowUp,
    required this.etaDateTime,
    required this.owner,
    required this.customerRemark,
    required this.insertDate,
    required this.ceName,
    required this.remark,
    required this.atmAddress,
    required this.siteId,
    required this.himsTicketStatus,
    required this.flagStatus,
  });

  factory TicketHistoryData.fromJson(Map<String, dynamic> json) =>
      TicketHistoryData(
        id: json["id"],
        rno: json["rno"],
        ticketNumber: json["ticketNumber"],
        bank: json["bank"],
        equipmentId: json["equipmentId"],
        model: json["model"],
        atmCategory: json["atmCategory"],
        atmClassification: json["atmClassification"],
        callDate: json["callDate"],
        createdDate: json["createdDate"],
        callType: json["callType"],
        subCallType: json["subCallType"],
        completionDateWithTime: json["completionDateWithTime"],
        downtimeInMins: json["downtimeInMins"],
        vendor: json["vendor"],
        serviceCode: json["serviceCode"],
        diagnosis: json["diagnosis"],
        eventCode: json["eventCode"],
        helpdeskName: json["helpdeskName"],
        lastAllocatedTime: DateTime.parse(json["lastAllocatedTime"]),
        lastComment: json["lastComment"],
        lastActivity: json["lastActivity"],
        status: json["status"],
        subStatus: json["subStatus"],
        ro: json["ro"],
        site: json["site"],
        address: json["address"],
        city: json["city"],
        locationName: json["locationName"],
        state: json["state"],
        nextFollowUp: json["nextFollowUp"],
        etaDateTime: json["etaDateTime"],
        owner: json["owner"],
        customerRemark: json["customerRemark"],
        insertDate: DateTime.parse(json["insertDate"]),
        ceName: json["ceName"],
        remark: json["remark"],
        atmAddress: json["atmAddress"],
        siteId: json["siteId"],
        himsTicketStatus: json["himsTicketStatus"],
        flagStatus: json["flagStatus"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "rno": rno,
        "ticketNumber": ticketNumber,
        "bank": bank,
        "equipmentId": equipmentId,
        "model": model,
        "atmCategory": atmCategory,
        "atmClassification": atmClassification,
        "callDate": callDate,
        "createdDate": createdDate,
        "callType": callType,
        "subCallType": subCallType,
        "completionDateWithTime": completionDateWithTime,
        "downtimeInMins": downtimeInMins,
        "vendor": vendor,
        "serviceCode": serviceCode,
        "diagnosis": diagnosis,
        "eventCode": eventCode,
        "helpdeskName": helpdeskName,
        "lastAllocatedTime": lastAllocatedTime.toIso8601String(),
        "lastComment": lastComment,
        "lastActivity": lastActivity,
        "status": status,
        "subStatus": subStatus,
        "ro": ro,
        "site": site,
        "address": address,
        "city": city,
        "locationName": locationName,
        "state": state,
        "nextFollowUp": nextFollowUp,
        "etaDateTime": etaDateTime,
        "owner": owner,
        "customerRemark": customerRemark,
        "insertDate": insertDate.toIso8601String(),
        "ceName": ceName,
        "remark": remark,
        "atmAddress": atmAddress,
        "siteId": siteId,
        "himsTicketStatus": himsTicketStatus,
        "flagStatus": flagStatus,
      };
}
