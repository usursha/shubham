// To parse this JSON data, do
//
//     final dashboardStatusModel = dashboardStatusModelFromJson(jsonString);

import 'dart:convert';

List<DashboardStatusModel> dashboardStatusModelFromJson(String str) =>
    List<DashboardStatusModel>.from(
        json.decode(str).map((x) => DashboardStatusModel.fromJson(x)));

String dashboardStatusModelToJson(List<DashboardStatusModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class DashboardStatusModel {
  final String? apiUrl;
  final int? status;

  DashboardStatusModel({
    this.apiUrl,
    this.status,
  });

  factory DashboardStatusModel.fromJson(Map<String, dynamic> json) =>
      DashboardStatusModel(
        apiUrl: json["apiUrl"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "apiUrl": apiUrl,
        "status": status,
      };
}
