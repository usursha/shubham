// To parse this JSON data, do
//
//     final ceListResponseModel = ceListResponseModelFromJson(jsonString);

import 'dart:convert';

List<CeListResponseModel> ceListResponseModelFromJson(String str) =>
    List<CeListResponseModel>.from(
        json.decode(str).map((x) => CeListResponseModel.fromJson(x)));

String ceListResponseModelToJson(List<CeListResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CeListResponseModel {
  int srno;
  String ceUserId;
  String displayName;
  int atmCount;

  CeListResponseModel({
    required this.srno,
    required this.ceUserId,
    required this.displayName,
    required this.atmCount,
  });

  factory CeListResponseModel.fromJson(Map<String, dynamic> json) =>
      CeListResponseModel(
        srno: json["srno"],
        ceUserId: json["ceUserId"],
        displayName: json["displayName"],
        atmCount: json["atmCount"],
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "ceUserId": ceUserId,
        "displayName": displayName,
        "atmCount": atmCount,
      };
}
