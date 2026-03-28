// To parse this JSON data, do
//
//     final indexOfTicketListResponsetModel = indexOfTicketListResponsetModelFromJson(jsonString);

import 'dart:convert';

IndexOfTicketListResponsetModel indexOfTicketListResponsetModelFromJson(
        String str) =>
    IndexOfTicketListResponsetModel.fromJson(json.decode(str));

String indexOfTicketListResponsetModelToJson(
        IndexOfTicketListResponsetModel data) =>
    json.encode(data.toJson());

class IndexOfTicketListResponsetModel {
  int? totalCount;
  List<GroupedTicket>? groupedTickets;

  IndexOfTicketListResponsetModel({
    this.totalCount,
    this.groupedTickets,
  });

  factory IndexOfTicketListResponsetModel.fromJson(Map<String, dynamic> json) =>
      IndexOfTicketListResponsetModel(
        totalCount: json["totalCount"] ?? 0,
        groupedTickets: List<GroupedTicket>.from(
            json["groupedTickets"].map((x) => GroupedTicket.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "totalCount": totalCount,
        "groupedTickets":
            List<dynamic>.from(groupedTickets!.map((x) => x.toJson())),
      };
}

class GroupedTicket {
  String? date;
  List<IndexOfTicketData>? ticketData;

  GroupedTicket({
    this.date,
    this.ticketData,
  });

  factory GroupedTicket.fromJson(Map<String, dynamic> json) => GroupedTicket(
        date: json["date"],
        ticketData: List<IndexOfTicketData>.from(
            json["ticketData"].map((x) => IndexOfTicketData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "ticketData": List<dynamic>.from(ticketData!.map((x) => x.toJson())),
      };
}

class IndexOfTicketData {
  int? rno;
  String? ticketNumber;
  String? bank;
  String? equipmentId;
  String? model;
  String? atmCategory;
  String? atmClassification;
  String? callDate;
  String? createdDate;
  String? callType;
  String? subCallType;
  String? completionDateWithTime;
  String? downtimeInMins;
  String? vendor;
  String? serviceCode;
  String? diagnosis;
  String? eventCode;
  String? helpdeskName;
  String? lastAllocatedTime;
  dynamic lastComment;
  dynamic lastActivity;
  String? status;
  String? subStatus;
  String? ro;
  String? site;
  String? address;
  String? city;
  String? locationName;
  String? state;
  dynamic nextFollowUp;
  String? etaDateTime;
  String? owner;
  dynamic customerRemark;
  int? ageingDays;
  String? ceName;
  String? totalRecords;
  String? currentPage;
  String? pageSize;
  String? totalPages;
  String? himsTicketStatus;

  IndexOfTicketData({
    this.rno,
    this.ticketNumber,
    this.bank,
    this.equipmentId,
    this.model,
    this.atmCategory,
    this.atmClassification,
    this.callDate,
    this.createdDate,
    this.callType,
    this.subCallType,
    this.completionDateWithTime,
    this.downtimeInMins,
    this.vendor,
    this.serviceCode,
    this.diagnosis,
    this.eventCode,
    this.helpdeskName,
    this.lastAllocatedTime,
    this.lastComment,
    this.lastActivity,
    this.status,
    this.subStatus,
    this.ro,
    this.site,
    this.address,
    this.city,
    this.locationName,
    this.state,
    this.nextFollowUp,
    this.etaDateTime,
    this.owner,
    this.customerRemark,
    this.ageingDays,
    this.ceName,
    this.totalRecords,
    this.currentPage,
    this.pageSize,
    this.totalPages,
    this.himsTicketStatus,
  });

  factory IndexOfTicketData.fromJson(Map<String, dynamic> json) =>
      IndexOfTicketData(
        rno: json["rno"] ?? 0,
        ticketNumber: json["ticketNumber"] ?? "",
        bank: json["bank"] ?? "",
        equipmentId: json["equipmentId"] ?? "",
        model: json["model"] ?? "",
        atmCategory: json["atmCategory"] ?? "",
        atmClassification: json["atmClassification"] ?? "",
        callDate: json["callDate"] ?? "",
        createdDate: json["createdDate"] ?? "",
        callType: json["callType"] ?? "",
        subCallType: json["subCallType"] ?? "",
        completionDateWithTime: json["completionDateWithTime"] ?? "",
        downtimeInMins: json["downtimeInMins"] ?? "",
        vendor: json["vendor"] ?? "",
        serviceCode: json["serviceCode"] ?? "",
        diagnosis: json["diagnosis"] ?? "",
        eventCode: json["eventCode"] ?? "",
        helpdeskName: json["helpdeskName"] ?? "",
        lastAllocatedTime: json["lastAllocatedTime"] ?? "",
        lastComment: json["lastComment"] ?? "",
        lastActivity: json["lastActivity"] ?? "",
        status: json["status"] ?? "",
        subStatus: json["subStatus"] ?? "",
        ro: json["ro"] ?? "",
        site: json["site"] ?? "",
        address: json["address"] ?? "",
        city: json["city"] ?? "",
        locationName: json["locationName"] ?? "",
        state: json["state"] ?? "",
        nextFollowUp: json["nextFollowUp"] ?? "",
        etaDateTime: json["etaDateTime"] ?? "",
        owner: json["owner"] ?? "",
        customerRemark: json["customerRemark"] ?? "",
        ageingDays: json["ageingDays"] ?? 0,
        ceName: json["ceName"] ?? "",
        totalRecords: json["totalRecords"] ?? "",
        currentPage: json["currentPage"] ?? "",
        pageSize: json["pageSize"] ?? "",
        totalPages: json["totalPages"] ?? "",
        himsTicketStatus: json["himsTicketStatus"] ?? "",
      );

  Map<String, dynamic> toJson() => {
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
        "lastAllocatedTime": lastAllocatedTime,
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
        "ageingDays": ageingDays,
        "ceName": ceName,
        "totalRecords": totalRecords,
        "currentPage": currentPage,
        "pageSize": pageSize,
        "totalPages": totalPages,
        "himsTicketStatus": himsTicketStatus,
      };
}
