// To parse this JSON data, do
//
//     final atmLocationResponseModel = atmLocationResponseModelFromJson(jsonString);

import 'dart:convert';

AtmLocationResponseModel atmLocationResponseModelFromJson(String str) =>
    AtmLocationResponseModel.fromJson(json.decode(str));

String atmLocationResponseModelToJson(AtmLocationResponseModel data) =>
    json.encode(data.toJson());

class AtmLocationResponseModel {
  int srNo;
  String atmId;
  String bankName;
  String model;
  String warranty;
  String siteId;
  String otherAtms;
  String address;
  dynamic lastVisited;

  AtmLocationResponseModel({
    required this.srNo,
    required this.atmId,
    required this.bankName,
    required this.model,
    required this.warranty,
    required this.siteId,
    required this.otherAtms,
    required this.address,
    required this.lastVisited,
  });

  factory AtmLocationResponseModel.fromJson(Map<String, dynamic> json) =>
      AtmLocationResponseModel(
        srNo: json["srNo"] ?? "",
        atmId: json["atmId"] ?? "",
        bankName: json["bankName"] ?? "",
        model: json["model"] ?? "",
        warranty: json["warranty"] ?? "",
        siteId: json["siteId"] ?? "",
        otherAtms: json["otherAtms"] ?? "",
        address: json["address"] ?? "",
        lastVisited: json["lastVisited"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "atmId": atmId,
        "bankName": bankName,
        "model": model,
        "warranty": warranty,
        "siteId": siteId,
        "otherAtms": otherAtms,
        "address": address,
        "lastVisited": lastVisited,
      };
}
