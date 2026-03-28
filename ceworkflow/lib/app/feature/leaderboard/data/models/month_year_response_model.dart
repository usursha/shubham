// To parse this JSON data, do
//
//     final monthYearResponseModel = monthYearResponseModelFromJson(jsonString);

import 'dart:convert';

List<MonthYearResponseModel> monthYearResponseModelFromJson(String str) => List<MonthYearResponseModel>.from(json.decode(str).map((x) => MonthYearResponseModel.fromJson(x)));

String monthYearResponseModelToJson(List<MonthYearResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MonthYearResponseModel {
  String monthyear;

  MonthYearResponseModel({
    required this.monthyear,
  });

  factory MonthYearResponseModel.fromJson(Map<String, dynamic> json) => MonthYearResponseModel(
    monthyear: json["monthyear"],
  );

  Map<String, dynamic> toJson() => {
    "monthyear": monthyear,
  };
}
