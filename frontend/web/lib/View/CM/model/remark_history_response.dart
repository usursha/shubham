// To parse this JSON data, do
//
//     final remarkHistoryResponse = remarkHistoryResponseFromJson(jsonString);

import 'dart:convert';

List<RemarkHistoryResponse> remarkHistoryResponseFromJson(String str) =>
    List<RemarkHistoryResponse>.from(
        json.decode(str).map((x) => RemarkHistoryResponse.fromJson(x)));

String remarkHistoryResponseToJson(List<RemarkHistoryResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RemarkHistoryResponse {
  String date;
  List<Datum> data;

  RemarkHistoryResponse({
    required this.date,
    required this.data,
  });

  factory RemarkHistoryResponse.fromJson(Map<String, dynamic> json) =>
      RemarkHistoryResponse(
        date: json["date"] ?? "",
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "date": date,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String username;
  String comment;
  String date;
  String owner;
  String subcallType;
  String etaTime;

  Datum({
    required this.username,
    required this.comment,
    required this.date,
    required this.owner,
    required this.subcallType,
    required this.etaTime,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        username: json["username"] ?? "",
        comment: json["comment"] ?? "",
        date: json["date"] ?? "",
        owner: json["owner"] ?? "",
        subcallType: json["subcallType"] ?? "",
        etaTime: json["etaTime"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "comment": comment,
        "date": date,
        "owner": owner,
        "subcallType": subcallType,
        "etaTime": etaTime,
      };
}
