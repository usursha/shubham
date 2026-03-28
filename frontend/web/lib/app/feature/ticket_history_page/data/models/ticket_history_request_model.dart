// To parse this JSON data, do
//
//     final ticketHistoryRequestModel = ticketHistoryRequestModelFromJson(jsonString);

import 'dart:convert';

TicketHistoryRequestModel ticketHistoryRequestModelFromJson(String str) =>
    TicketHistoryRequestModel.fromJson(json.decode(str));

String ticketHistoryRequestModelToJson(TicketHistoryRequestModel data) =>
    json.encode(data.toJson());

class TicketHistoryRequestModel {
  String cmUserId;
  int pageNumber;
  int pageSize;
  String flag;
  String? searchText;

  TicketHistoryRequestModel({
    required this.cmUserId,
    required this.pageNumber,
    required this.pageSize,
    required this.flag,
    required this.searchText,
  });

  factory TicketHistoryRequestModel.fromJson(Map<String, dynamic> json) =>
      TicketHistoryRequestModel(
        cmUserId: json["cm_user_id"],
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        flag: json["flag"],
        searchText: json["searchText"],
      );

  Map<String, dynamic> toJson() => {
        "cm_user_id": cmUserId,
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "flag": flag,
        "searchText": searchText,
      };
}
