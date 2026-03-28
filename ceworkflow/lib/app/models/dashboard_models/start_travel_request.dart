// To parse this JSON data, do
//
//     final startTravelRequest = startTravelRequestFromJson(jsonString);

import 'dart:convert';

StartTravelRequest startTravelRequestFromJson(dynamic str) =>
    StartTravelRequest.fromJson(str);

Map<String, dynamic> startTravelRequestToJson(StartTravelRequest data) =>
    data.toJson();

class StartTravelRequest {
  int? id;
  String? ticketNo;
  String? atmId;
  String? bank;
  String? siteName;
  String? owner;
  String? vendor;
  String? error;
  int? remainingTime;
  bool? atSite;
  bool? travellingToSite;
  String? workMode;
  String? travelMode;
  String? travelEtaDateTime;
  String? travelEtaTime;
  String? travelDuration;

  StartTravelRequest({
    this.id,
    this.ticketNo,
    this.atmId,
    this.bank,
    this.siteName,
    this.owner,
    this.vendor,
    this.error,
    this.remainingTime,
    this.atSite,
    this.travellingToSite,
    this.workMode,
    this.travelMode,
    this.travelEtaDateTime,
    this.travelEtaTime,
    this.travelDuration,
  });

  factory StartTravelRequest.fromJson(Map<String, dynamic> json) =>
      StartTravelRequest(
        id: json["id"],
        ticketNo: json["ticketNo"],
        atmId: json["atmId"],
        bank: json["bank"],
        siteName: json["siteName"],
        owner: json["owner"],
        vendor: json["vendor"],
        error: json["error"],
        remainingTime: json["remainingTime"],
        atSite: json["atSite"],
        travellingToSite: json["travellingToSite"],
        workMode: json["workMode"],
        travelMode: json["travelMode"],
        travelEtaDateTime: json["travelEtaDateTime"],
        travelEtaTime: json["travelEtaTime"],
        travelDuration: json["travelDuration"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "ticketNo": ticketNo,
        "atmId": atmId,
        "bank": bank,
        "siteName": siteName,
        "owner": owner,
        "vendor": vendor,
        "error": error,
        "remainingTime": remainingTime,
        "atSite": atSite,
        "travellingToSite": travellingToSite,
        "workMode": workMode,
        "travelMode": travelMode,
        "travelEtaDateTime": travelEtaDateTime,
        "travelEtaTime": travelEtaTime,
        "travelDuration": travelDuration,
      };
}
