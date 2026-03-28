// To parse this JSON data, do
//
//     final scoreCardResponseModel = scoreCardResponseModelFromJson(jsonString);

import 'dart:convert';

List<ScoreCardResponseModel> scoreCardResponseModelFromJson(String str) => List<ScoreCardResponseModel>.from(json.decode(str).map((x) => ScoreCardResponseModel.fromJson(x)));

String scoreCardResponseModelToJson(List<ScoreCardResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ScoreCardResponseModel {
  dynamic id;
  String title;
  List<FinancialYearData> financialYearData;

  ScoreCardResponseModel({
    required this.id,
    required this.title,
    required this.financialYearData,
  });

  factory ScoreCardResponseModel.fromJson(Map<String, dynamic> json) => ScoreCardResponseModel(
    id: json["id"],
    title: json["title"],
    financialYearData: List<FinancialYearData>.from(json["financialYearData"].map((x) => FinancialYearData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "financialYearData": List<dynamic>.from(financialYearData.map((x) => x.toJson())),
  };
}

class FinancialYearData {
  String monthName;
  int year;
  int target;
  int achieved;
  int rank;
  dynamic incentiveAmount;
  dynamic totalIncentiveAmount;
  dynamic consistencyBonusAmount;

  FinancialYearData({
    required this.monthName,
    required this.year,
    required this.target,
    required this.achieved,
    required this.rank,
    required this.incentiveAmount,
    required this.totalIncentiveAmount,
    required this.consistencyBonusAmount,
  });

  factory FinancialYearData.fromJson(Map<String, dynamic> json) => FinancialYearData(
    monthName: json["monthName"] ?? "",
    year: json["year"] ?? 0,
    target: json["target"] ?? 0,
    achieved: json["achieved"] ?? 0,
    rank: json["rank"] ?? 0.0,
    incentiveAmount: json["incentiveAmount"] ?? 0,
    totalIncentiveAmount: json["totalIncentiveAmount"] ?? 0,
    consistencyBonusAmount: json["consistencyBonusAmount"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "monthName": monthName,
    "year": year,
    "target": target,
    "achieved": achieved,
    "rank": rank,
    "incentiveAmount": incentiveAmount,
    "totalIncentiveAmount": totalIncentiveAmount,
    "consistencyBonusAmount": consistencyBonusAmount,
  };
}
