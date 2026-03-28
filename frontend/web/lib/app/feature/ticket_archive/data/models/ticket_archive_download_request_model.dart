// To parse this JSON data, do
//
//     final ticketArchiveDownloadRequestModel = ticketArchiveDownloadRequestModelFromJson(jsonString);

import 'dart:convert';

TicketArchiveDownloadRequestModel ticketArchiveDownloadRequestModelFromJson(
        String str) =>
    TicketArchiveDownloadRequestModel.fromJson(json.decode(str));

String ticketArchiveDownloadRequestModelToJson(
        TicketArchiveDownloadRequestModel data) =>
    json.encode(data.toJson());

class TicketArchiveDownloadRequestModel {
  String startdate;
  String enddate;
  String bankname;
  String atmid;
  String ticketno;
  String userid;

  TicketArchiveDownloadRequestModel({
    required this.startdate,
    required this.enddate,
    required this.bankname,
    required this.atmid,
    required this.ticketno,
    required this.userid,
  });

  factory TicketArchiveDownloadRequestModel.fromJson(
          Map<String, dynamic> json) =>
      TicketArchiveDownloadRequestModel(
        startdate: json["startdate"],
        enddate: json["enddate"],
        bankname: json["bankname"],
        atmid: json["atmid"],
        ticketno: json["ticketno"],
        userid: json["userid"],
      );

  Map<String, dynamic> toJson() => {
        "startdate": startdate,
        "enddate": enddate,
        "bankname": bankname,
        "atmid": atmid,
        "ticketno": ticketno,
        "userid": userid,
      };
}
