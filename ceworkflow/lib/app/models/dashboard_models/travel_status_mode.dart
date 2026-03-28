// To parse this JSON data, do
//
//     final travelStatusResponse = travelStatusResponseFromJson(jsonString);

import 'dart:convert';

TravelStatusResponse travelStatusResponseFromJson(dynamic str) =>
    TravelStatusResponse.fromJson(str);

String travelStatusResponseToJson(TravelStatusResponse data) =>
    json.encode(data.toJson());

class TravelStatusResponse {
  int? srNo;
  String? message;
  String? colorCodeHex;
  String? textColourHex;
  String? atmId;
  String? ticketNumber;
  String? travelEtaDatetime;
  String? lastModifiedTime;
  int? travelDuration;
  int? isDurationCrossed;
  int? isTravelling;

  TravelStatusResponse({
    this.srNo,
    this.message,
    this.colorCodeHex,
    this.textColourHex,
    this.atmId,
    this.ticketNumber,
    this.travelEtaDatetime,
    this.lastModifiedTime,
    this.travelDuration,
    this.isDurationCrossed,
    this.isTravelling,
  });

  factory TravelStatusResponse.fromJson(Map<String, dynamic> json) =>
      TravelStatusResponse(
        srNo: json["srNo"],
        message: json["message"],
        colorCodeHex: json["colorCodeHex"],
        textColourHex: json["textColourHex"],
        atmId: json["atmId"],
        ticketNumber: json["ticketNumber"],
        travelEtaDatetime: json["travelEtaDatetime"],
        lastModifiedTime: json["lastModifiedTime"],
        travelDuration: json["travelDuration"],
        isDurationCrossed: json["isDurationCrossed"],
        isTravelling: json["isTravelling"],
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "message": message,
        "colorCodeHex": colorCodeHex,
        "textColourHex": textColourHex,
        "atmId": atmId,
        "ticketNumber": ticketNumber,
        "travelEtaDatetime": travelEtaDatetime,
        "lastModifiedTime": lastModifiedTime,
        "travelDuration": travelDuration,
        "isDurationCrossed": isDurationCrossed,
        "isTravelling": isTravelling,
      };
}
