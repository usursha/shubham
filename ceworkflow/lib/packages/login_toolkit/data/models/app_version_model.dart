// To parse this JSON data, do
//
//     final appVersionResponse = appVersionResponseFromJson(jsonString);

import 'dart:convert';

AppVersionResponse appVersionResponseFromJson(dynamic str) =>
    AppVersionResponse.fromJson(str);

String appVersionResponseToJson(AppVersionResponse data) =>
    json.encode(data.toJson());

class AppVersionResponse {
  int? srNo;
  int? updateAvailable;

  AppVersionResponse({
    this.srNo,
    this.updateAvailable,
  });

  factory AppVersionResponse.fromJson(Map<String, dynamic> json) =>
      AppVersionResponse(
        srNo: json["srNo"] ?? 0,
        updateAvailable: json["updateAvailable"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "updateAvailable": updateAvailable,
      };
}
