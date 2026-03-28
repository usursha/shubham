// To parse this JSON data, do
//
//     final ceMappingDetailsResponseModel = ceMappingDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

List<CeTempMappingDetailsResponseModel> ceMappingDetailsResponseModelFromJson(String str) => List<CeTempMappingDetailsResponseModel>.from(json.decode(str).map((x) => CeTempMappingDetailsResponseModel.fromJson(x)));

String ceMappingDetailsResponseModelToJson(List<CeTempMappingDetailsResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CeTempMappingDetailsResponseModel {
  int? userId;
  String? userName;
  int? leaveId;
  String? startRange;
  String? endRange;
  String? fullName;
  String? emailId;
  String? address;
  int? mappedAtm;
  int? totalAtms;
  String? percentageMapped;

  CeTempMappingDetailsResponseModel({
    this.userId,
    this.userName,
    this.leaveId,
    this.startRange,
    this.endRange,
    this.fullName,
    this.emailId,
    this.address,
    this.mappedAtm,
    this.totalAtms,
    this.percentageMapped,
  });

  factory CeTempMappingDetailsResponseModel.fromJson(Map<String, dynamic> json) => CeTempMappingDetailsResponseModel(
    userId: json["userId"],
    userName: json["userName"],
    leaveId: json["leaveId"],
    startRange: json["startRange"],
    endRange: json["endRange"],
    fullName: json["fullName"],
    emailId: json["emailId"],
    address: json["address"],
    mappedAtm: json["mappedAtm"],
    totalAtms: json["totalAtms"],
    percentageMapped: json["percentageMapped"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "userName": userName,
    "leaveId": leaveId,
    "startRange": startRange,
    "endRange": endRange,
    "fullName": fullName,
    "emailId": emailId,
    "address": address,
    "mappedAtm": mappedAtm,
    "totalAtms": totalAtms,
    "percentageMapped": percentageMapped,
  };
}
