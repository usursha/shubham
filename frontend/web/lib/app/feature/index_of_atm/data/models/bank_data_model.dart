import 'package:flutter/material.dart';
import 'dart:convert';

class BankData {
  int id;
  String atmid;
  String bankname;
  String grade;
  String address;
  String machineStatus;
  int openTickets;
  String errorCategory;
  String ownership;
  String ticketAging;
  String transactionTrend;
  String mtdPerformance;
  String uptimeTrend;
  ValueNotifier<String?>? uptimeStatus;
  String mtdUptime;
  String nameOfChannelExecutive;
  String nameOfSecondaryChannelExecutive;
  String lastVisitedOn;

  factory BankData.fromRawJson(String str) => BankData.fromJson(json.decode(str));

  BankData({
    required this.id,
    required this.atmid,
    required this.bankname,
    required this.grade,
    required this.address,
    required this.machineStatus,
    required this.openTickets,
    required this.errorCategory,
    required this.ownership,
    required this.ticketAging,
    required this.transactionTrend,
    required this.mtdPerformance,
    required this.uptimeTrend,
    required this.mtdUptime,
    required this.nameOfChannelExecutive,
    required this.nameOfSecondaryChannelExecutive,
    required this.lastVisitedOn,
    this.uptimeStatus,
  }) {
    uptimeStatus = ValueNotifier<String?>(null);
  }

  static List<BankData> fromList(List<dynamic> jsonList) {
    final list = <BankData>[];
    for (final elementJson in jsonList) {
      try {
        final obj = BankData.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  String toRawJson() => json.encode(toJson());

  factory BankData.fromJson(Map<String, dynamic> json) => BankData(
        id: json["id"] ?? 0,
        atmid: json["atmid"] ?? '',
        bankname: json["bankname"] ?? '',
        grade: json["grade"] ?? '',
        address: json["address"] ?? '',
        machineStatus: json["machineStatus"] ?? '',
        openTickets: json["openTickets"] ?? -1,
        errorCategory: json["errorCategory"] ?? '',
        ownership: json["ownership"] ?? '',
        ticketAging: json["ticketAging"] ?? '',
        transactionTrend: json["transactionTrend"] ?? '',
        mtdPerformance: json["mtdPerformance"] ?? '',
        uptimeTrend: json["uptimeTrend"] ?? '',
        // uptimeStatus: json["uptimeStatus"] ?? '',
        mtdUptime: json["mtdUptime"] ?? '',
        nameOfChannelExecutive: json["nameOfChannelExecutive"] ?? '',
        nameOfSecondaryChannelExecutive: json["nameOfSecondaryChannelExecutive"] ?? '',
        lastVisitedOn: json["lastVisitedOn"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "atmid": atmid,
        "bankname": bankname,
        "grade": grade,
        "address": address,
        "machineStatus": machineStatus,
        "openTickets": openTickets,
        "errorCategory": errorCategory,
        "ownership": ownership,
        "ticketAging": ticketAging,
        "transactionTrend": transactionTrend,
        "mtdPerformance": mtdPerformance,
        "uptimeTrend": uptimeTrend,
        // "uptimeStatus": uptimeStatus,
        "mtdUptime": mtdUptime,
        "nameOfChannelExecutive": nameOfChannelExecutive,
        "nameOfSecondaryChannelExecutive": nameOfSecondaryChannelExecutive,
        "lastVisitedOn": lastVisitedOn,
      };
}
