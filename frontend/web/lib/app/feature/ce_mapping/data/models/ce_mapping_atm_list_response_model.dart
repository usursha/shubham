// To parse this JSON data, do
//
//     final ceMappingAtmListResponseModel = ceMappingAtmListResponseModelFromJson(jsonString);

import 'dart:convert';

List<CeMappingAtmListResponseModel> ceMappingAtmListResponseModelFromJson(
        String str) =>
    List<CeMappingAtmListResponseModel>.from(
        json.decode(str).map((x) => CeMappingAtmListResponseModel.fromJson(x)));

String ceMappingAtmListResponseModelToJson(
        List<CeMappingAtmListResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CeMappingAtmListResponseModel {
  int srno;
  String atmId;
  String bankName;
  String siteName;

  CeMappingAtmListResponseModel({
    required this.srno,
    required this.atmId,
    required this.bankName,
    required this.siteName,
  });

  factory CeMappingAtmListResponseModel.fromJson(Map<String, dynamic> json) =>
      CeMappingAtmListResponseModel(
        srno: json["srno"] ?? "",
        atmId: json["atmId"] ?? "",
        bankName: json["bankName"] ?? "",
        siteName: json["siteName"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "atmId": atmId,
        "bankName": bankName,
        "siteName": siteName,
      };
}
