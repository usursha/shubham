// To parse this JSON data, do
//
//     final transactionVsTrendResponse = transactionVsTrendResponseFromJson(jsonString);

import 'dart:convert';

List<TransactionVsTrendResponse> transactionVsTrendResponseFromJson(
        String str) =>
    List<TransactionVsTrendResponse>.from(
        json.decode(str).map((x) => TransactionVsTrendResponse.fromJson(x)));

String transactionVsTrendResponseToJson(
        List<TransactionVsTrendResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TransactionVsTrendResponse {
  int srno;
  String date;
  String userId;
  String? transactionTrend;
  String? transactionTarget;

  TransactionVsTrendResponse({
    required this.srno,
    required this.date,
    required this.userId,
    required this.transactionTrend,
    required this.transactionTarget,
  });

  factory TransactionVsTrendResponse.fromJson(Map<String, dynamic> json) =>
      TransactionVsTrendResponse(
        srno: json["srno"],
        date: json["date"],
        userId: json["userId"],
        transactionTrend: json["transactionTrend"],
        transactionTarget: json["transactionTarget"],
      );

  Map<String, dynamic> toJson() => {
        "srno": srno ?? 0,
        "date": date ?? "",
        "userId": userId ?? "",
        "transactionTrend": transactionTrend ?? "",
        "transactionTarget": transactionTarget ?? "",
      };
}
