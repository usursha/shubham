// To parse this JSON data, do
//
//     final indexOfTicketSearchSuggestionRequestModel = indexOfTicketSearchSuggestionRequestModelFromJson(jsonString);

import 'dart:convert';

IndexOfTicketSearchSuggestionRequestModel
    indexOfTicketSearchSuggestionRequestModelFromJson(String str) =>
        IndexOfTicketSearchSuggestionRequestModel.fromJson(json.decode(str));

String indexOfTicketSearchSuggestionRequestModelToJson(
        IndexOfTicketSearchSuggestionRequestModel data) =>
    json.encode(data.toJson());

class IndexOfTicketSearchSuggestionRequestModel {
  String cmUserId;
  String flag;

  IndexOfTicketSearchSuggestionRequestModel({
    required this.cmUserId,
    required this.flag,
  });

  factory IndexOfTicketSearchSuggestionRequestModel.fromJson(
          Map<String, dynamic> json) =>
      IndexOfTicketSearchSuggestionRequestModel(
        cmUserId: json["cmUserId"],
        flag: json["flag"],
      );

  Map<String, dynamic> toJson() => {
        "cmUserId": cmUserId,
        "flag": flag,
      };
}
