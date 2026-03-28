// To parse this JSON data, do
//
//     final cashIndentDetailsResponse = cashIndentDetailsResponseFromJson(jsonString);

import 'dart:convert';

List<CashIndentDetailsResponse> cashIndentDetailsResponseFromJson(
        dynamic str) =>
    List<CashIndentDetailsResponse>.from(
        str.map((x) => CashIndentDetailsResponse.fromJson(x)));

String cashIndentDetailsResponseToJson(List<CashIndentDetailsResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CashIndentDetailsResponse {
  int? srNo;
  String? atmCode;
  String? account;
  DateTime? cashFillDate;
  String? cash100;
  String? cash200;
  String? cash500;
  String? cash2000;
  String? indentTotal;
  String? cra;

  CashIndentDetailsResponse({
    this.srNo,
    this.atmCode,
    this.account,
    this.cashFillDate,
    this.cash100,
    this.cash200,
    this.cash500,
    this.cash2000,
    this.indentTotal,
    this.cra,
  });

  factory CashIndentDetailsResponse.fromJson(Map<String, dynamic> json) =>
      CashIndentDetailsResponse(
        srNo: json["srNo"],
        atmCode: json["atmCode"],
        account: json["account"],
        cashFillDate: json["cashFillDate"] == null
            ? null
            : DateTime.parse(json["cashFillDate"]),
        cash100: json["cash100"],
        cash200: json["cash200"],
        cash500: json["cash500"],
        cash2000: json["cash2000"],
        indentTotal: json["indentTotal"],
        cra: json["cra"],
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "atmCode": atmCode,
        "account": account,
        "cashFillDate":
            "${cashFillDate!.year.toString().padLeft(4, '0')}-${cashFillDate!.month.toString().padLeft(2, '0')}-${cashFillDate!.day.toString().padLeft(2, '0')}",
        "cash100": cash100,
        "cash200": cash200,
        "cash500": cash500,
        "cash2000": cash2000,
        "indentTotal": indentTotal,
        "cra": cra,
      };
}
