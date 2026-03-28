// To parse this JSON data, do
//
//     final siteDataModel = siteDataModelFromJson(jsonString);

import 'dart:convert';

SiteDataModel siteDataModelFromJson(String str) =>
    SiteDataModel.fromJson(json.decode(str));

String siteDataModelToJson(SiteDataModel data) => json.encode(data.toJson());

class SiteDataModel {
  String atmId;
  String psid;
  String serialNo;
  String bankAccount;
  String siteCategory;
  String techLiveDate;
  String closureDate;
  String address;
  String city;
  String pincode;
  String district;
  String state;
  String siteLatitude;
  String siteLongitude;
  String circle;

  SiteDataModel({
    required this.atmId,
    required this.psid,
    required this.serialNo,
    required this.bankAccount,
    required this.siteCategory,
    required this.techLiveDate,
    required this.closureDate,
    required this.address,
    required this.city,
    required this.pincode,
    required this.district,
    required this.state,
    required this.siteLatitude,
    required this.siteLongitude,
    required this.circle,
  });

  factory SiteDataModel.fromJson(Map<String, dynamic> json) => SiteDataModel(
        atmId: json["atmId"] ?? "-",
        psid: json["psid"] ?? "-",
        serialNo: json["serialNo"] ?? "-",
        bankAccount: json["bankAccount"] ?? "-",
        siteCategory: json["siteCategory"] ?? "-",
        techLiveDate: json["techLiveDate"] ?? "-",
        closureDate: json["closureDate"] ?? "-",
        address: json["address"] ?? "-",
        city: json["city"] ?? "-",
        pincode: json["pincode"] ?? "-",
        district: json["district"] ?? "-",
        state: json["state"] ?? "-",
        siteLatitude: json["siteLatitude"] ?? "-",
        siteLongitude: json["siteLongitude"] ?? "-",
        circle: json["circle"] ?? "-",
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "psid": psid,
        "serialNo": serialNo,
        "bankAccount": bankAccount,
        "siteCategory": siteCategory,
        "techLiveDate": techLiveDate,
        "closureDate": closureDate,
        "address": address,
        "city": city,
        "pincode": pincode,
        "district": district,
        "state": state,
        "siteLatitude": siteLatitude,
        "siteLongitude": siteLongitude,
        "circle": circle,
      };
}
