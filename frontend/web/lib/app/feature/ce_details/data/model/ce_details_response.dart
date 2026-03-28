// To parse this JSON data, do
//
//     final ceDetailsResponse = ceDetailsResponseFromJson(jsonString);

import 'dart:convert';

CeDetailsResponse ceDetailsResponseFromJson(String str) => CeDetailsResponse.fromJson(json.decode(str));

String ceDetailsResponseToJson(CeDetailsResponse data) => json.encode(data.toJson());

class CeDetailsResponse {
  String? userDisplayName;
  String? dateOfBirth;
  String? postalAddress;
  String? mobileNo;
  String? employeeCode;
  String? circleArea;
  String? userEmail;
  String? userPhotoPath;
  int? isScreenEnable;
  int? isLogEnable;

  CeDetailsResponse({
    this.userDisplayName,
    this.dateOfBirth,
    this.postalAddress,
    this.mobileNo,
    this.employeeCode,
    this.circleArea,
    this.userEmail,
    this.userPhotoPath,
    this.isScreenEnable,
    this.isLogEnable,
  });

  factory CeDetailsResponse.fromJson(Map<String, dynamic> json) => CeDetailsResponse(
    userDisplayName: json["userDisplayName"],
    dateOfBirth: json["dateOfBirth"],
    postalAddress: json["postalAddress"],
    mobileNo: json["mobileNo"],
    employeeCode: json["employeeCode"],
    circleArea: json["circleArea"],
    userEmail: json["userEmail"],
    userPhotoPath: json["userPhotoPath"],
    isScreenEnable: json["isScreenEnable"],
    isLogEnable: json["isLogEnable"],
  );

  Map<String, dynamic> toJson() => {
    "userDisplayName": userDisplayName,
    "dateOfBirth": dateOfBirth,
    "postalAddress": postalAddress,
    "mobileNo": mobileNo,
    "employeeCode": employeeCode,
    "circleArea": circleArea,
    "userEmail": userEmail,
    "userPhotoPath": userPhotoPath,
    "isScreenEnable": isScreenEnable,
    "isLogEnable": isLogEnable,
  };
}
