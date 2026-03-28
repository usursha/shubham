// To parse this JSON data, do
//
//     final indexOfTicketListRequestModel = indexOfTicketListRequestModelFromJson(jsonString);

import 'dart:convert';

IndexOfTicketListRequestModel indexOfTicketListRequestModelFromJson(
        String str) =>
    IndexOfTicketListRequestModel.fromJson(json.decode(str));

String indexOfTicketListRequestModelToJson(
        IndexOfTicketListRequestModel data) =>
    json.encode(data.toJson());

class IndexOfTicketListRequestModel {
  String cmUserId;
  int pageSize;
  int pageNumber;
  String flag;
  dynamic searchText;

  IndexOfTicketListRequestModel({
    required this.cmUserId,
    required this.pageSize,
    required this.pageNumber,
    required this.flag,
    required this.searchText,
  });

  factory IndexOfTicketListRequestModel.fromJson(Map<String, dynamic> json) =>
      IndexOfTicketListRequestModel(
        cmUserId: json["cmUserId"],
        pageSize: json["pageSize"],
        pageNumber: json["pageNumber"],
        flag: json["flag"],
        searchText: json["searchText"],
      );

  Map<String, dynamic> toJson() => {
        "cmUserId": cmUserId,
        "pageSize": pageSize,
        "pageNumber": pageNumber,
        "flag": flag,
        "searchText": searchText,
      };
}
