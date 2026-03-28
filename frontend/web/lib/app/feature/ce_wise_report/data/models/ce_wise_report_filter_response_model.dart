// To parse this JSON data, do
//
//     final ceWiseReportFilterResponseModel = ceWiseReportFilterResponseModelFromJson(jsonString);

import 'dart:convert';

CeWiseReportFilterResponseModel ceWiseReportFilterResponseModelFromJson(
        String str) =>
    CeWiseReportFilterResponseModel.fromJson(json.decode(str));

String ceWiseReportFilterResponseModelToJson(
        CeWiseReportFilterResponseModel data) =>
    json.encode(data.toJson());

class CeWiseReportFilterResponseModel {
  List<UserDetail> userDetails;
  List<Range> uptimeRanges;
  List<Range> uptimeachievedRanges;
  List<Range> txnRanges;
  List<Range> txnachievedRanges;

  CeWiseReportFilterResponseModel({
    required this.userDetails,
    required this.uptimeRanges,
    required this.uptimeachievedRanges,
    required this.txnRanges,
    required this.txnachievedRanges,
  });

  factory CeWiseReportFilterResponseModel.fromJson(Map<String, dynamic> json) =>
      CeWiseReportFilterResponseModel(
        userDetails: List<UserDetail>.from(
            json["userDetails"].map((x) => UserDetail.fromJson(x))),
        uptimeRanges: List<Range>.from(
            json["uptimeRanges"].map((x) => Range.fromJson(x))),
        uptimeachievedRanges: List<Range>.from(
            json["uptimeachievedRanges"].map((x) => Range.fromJson(x))),
        txnRanges:
            List<Range>.from(json["txnRanges"].map((x) => Range.fromJson(x))),
        txnachievedRanges: List<Range>.from(
            json["txnachievedRanges"].map((x) => Range.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "userDetails": List<dynamic>.from(userDetails.map((x) => x.toJson())),
        "uptimeRanges": List<dynamic>.from(uptimeRanges.map((x) => x.toJson())),
        "uptimeachievedRanges":
            List<dynamic>.from(uptimeachievedRanges.map((x) => x.toJson())),
        "txnRanges": List<dynamic>.from(txnRanges.map((x) => x.toJson())),
        "txnachievedRanges":
            List<dynamic>.from(txnachievedRanges.map((x) => x.toJson())),
      };
}

class Range {
  int id;
  String name;
  String range;

  Range({
    required this.id,
    required this.name,
    required this.range,
  });

  factory Range.fromJson(Map<String, dynamic> json) => Range(
        id: json["id"],
        name: json["name"],
        range: json["range"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "range": range,
      };
}

class UserDetail {
  String ceUserId;
  String ceName;
  String ceEmail;
  String ceMobile;

  UserDetail({
    required this.ceUserId,
    required this.ceName,
    required this.ceEmail,
    required this.ceMobile,
  });

  factory UserDetail.fromJson(Map<String, dynamic> json) => UserDetail(
        ceUserId: json["ceUserId"],
        ceName: json["ceName"],
        ceEmail: json["ceEmail"],
        ceMobile: json["ceMobile"],
      );

  Map<String, dynamic> toJson() => {
        "ceUserId": ceUserId,
        "ceName": ceName,
        "ceEmail": ceEmail,
        "ceMobile": ceMobile,
      };
}
