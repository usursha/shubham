// To parse this JSON data, do
//
//     final remarkHistoryResponse = remarkHistoryResponseFromJson(jsonString);

import 'dart:convert';

List<RemarkHistoryResponse> remarkHistoryResponseFromJson(dynamic str) =>
    List<RemarkHistoryResponse>.from(
        str.map((x) => RemarkHistoryResponse.fromJson(x)));

String remarkHistoryResponseToJson(List<RemarkHistoryResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RemarkHistoryResponse {
  String? username;
  String? comment;
  String? date;
  String? owner;
  String? subcallType;

  RemarkHistoryResponse({
    this.username,
    this.comment,
    this.date,
    this.owner,
    this.subcallType,
  });

  factory RemarkHistoryResponse.fromJson(Map<String, dynamic> json) =>
      RemarkHistoryResponse(
        username: json["username"],
        comment: json["comment"],
        date: json["date"],
        owner: json["owner"],
        subcallType: json["subcallType"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "comment": comment,
        "date": date,
        "owner": owner,
        "subcallType": subcallType,
      };
}
