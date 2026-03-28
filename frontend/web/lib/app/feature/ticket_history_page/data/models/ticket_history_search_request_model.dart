// To parse this JSON data, do
//
//     final ticketsHistoryRequestModel = ticketsHistoryRequestModelFromJson(jsonString);

import 'dart:convert';

TicketsHistoryRequestModel ticketsHistoryRequestModelFromJson(String str) =>
    TicketsHistoryRequestModel.fromJson(json.decode(str));

String ticketsHistoryRequestModelToJson(TicketsHistoryRequestModel data) =>
    json.encode(data.toJson());

class TicketsHistoryRequestModel {
  String cmUserId;

  TicketsHistoryRequestModel({
    required this.cmUserId,
  });

  factory TicketsHistoryRequestModel.fromJson(Map<String, dynamic> json) =>
      TicketsHistoryRequestModel(
        cmUserId: json["cmUserId"],
      );

  Map<String, dynamic> toJson() => {
        "cmUserId": cmUserId,
      };
}
