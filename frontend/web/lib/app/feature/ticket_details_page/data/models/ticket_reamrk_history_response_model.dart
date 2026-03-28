// To parse this JSON data, do
//
//     final ticketRemarkHistoryResponseModel = ticketRemarkHistoryResponseModelFromJson(jsonString);

import 'dart:convert';

TicketRemarkHistoryResponseModel ticketRemarkHistoryResponseModelFromJson(
        String str) =>
    TicketRemarkHistoryResponseModel.fromJson(json.decode(str));

String ticketRemarkHistoryResponseModelToJson(
        TicketRemarkHistoryResponseModel data) =>
    json.encode(data.toJson());

class TicketRemarkHistoryResponseModel {
  dynamic id;
  int totalCount;
  List<RemarkHistoryRecord> record;

  TicketRemarkHistoryResponseModel({
    required this.id,
    required this.totalCount,
    required this.record,
  });

  factory TicketRemarkHistoryResponseModel.fromJson(
          Map<String, dynamic> json) =>
      TicketRemarkHistoryResponseModel(
        id: json["id"],
        totalCount: json["totalCount"],
        record: List<RemarkHistoryRecord>.from(
            json["record"].map((x) => RemarkHistoryRecord.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "totalCount": totalCount,
        "record": List<dynamic>.from(record.map((x) => x.toJson())),
      };
}

class RemarkHistoryRecord {
  dynamic id;
  String date;
  List<RemarkHistoryData> data;

  RemarkHistoryRecord({
    required this.id,
    required this.date,
    required this.data,
  });

  factory RemarkHistoryRecord.fromJson(Map<String, dynamic> json) =>
      RemarkHistoryRecord(
        id: json["id"],
        date: json["date"],
        data: List<RemarkHistoryData>.from(
            json["data"].map((x) => RemarkHistoryData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "date": date,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class RemarkHistoryData {
  String username;
  String comment;
  String date;
  String owner;
  String subcallType;
  String etaTime;
  String vendor;

  RemarkHistoryData({
    required this.username,
    required this.comment,
    required this.date,
    required this.owner,
    required this.subcallType,
    required this.etaTime,
    required this.vendor,
  });

  factory RemarkHistoryData.fromJson(Map<String, dynamic> json) =>
      RemarkHistoryData(
        username: json["username"],
        comment: json["comment"],
        date: json["date"],
        owner: json["owner"],
        subcallType: json["subcallType"],
        etaTime: json["etaTime"],
        vendor: json["vendor"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "comment": comment,
        "date": date,
        "owner": owner,
        "subcallType": subcallType,
        "etaTime": etaTime,
        "vendor": vendor,
      };
}
