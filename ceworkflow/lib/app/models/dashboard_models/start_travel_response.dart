// To parse this JSON data, do
//
//     final startTravelResponse = startTravelResponseFromJson(jsonString);

import 'dart:convert';

StartTravelResponse startTravelResponseFromJson(dynamic str) =>
    StartTravelResponse.fromJson(str);

String startTravelResponseToJson(StartTravelResponse data) =>
    json.encode(data.toJson());

class StartTravelResponse {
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
  DateTime? travelEtaDate;
  Travel? travelEtaTime;
  Travel? travelDuration;

  StartTravelResponse({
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
    this.travelEtaDate,
    this.travelEtaTime,
    this.travelDuration,
  });

  factory StartTravelResponse.fromJson(Map<String, dynamic> json) =>
      StartTravelResponse(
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
        travelEtaDate: json["travelEtaDate"] == null
            ? null
            : DateTime.parse(json["travelEtaDate"]),
        travelEtaTime: json["travelEtaTime"] == null
            ? null
            : Travel.fromJson(json["travelEtaTime"]),
        travelDuration: json["travelDuration"] == null
            ? null
            : Travel.fromJson(json["travelDuration"]),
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
        "travelEtaDate":
            "${travelEtaDate!.year.toString().padLeft(4, '0')}-${travelEtaDate!.month.toString().padLeft(2, '0')}-${travelEtaDate!.day.toString().padLeft(2, '0')}",
        "travelEtaTime": travelEtaTime?.toJson(),
        "travelDuration": travelDuration?.toJson(),
      };
}

class Travel {
  int? hour;
  int? minute;
  int? second;
  int? nano;

  Travel({
    this.hour,
    this.minute,
    this.second,
    this.nano,
  });

  factory Travel.fromJson(Map<String, dynamic> json) => Travel(
        hour: json["hour"],
        minute: json["minute"],
        second: json["second"],
        nano: json["nano"],
      );

  Map<String, dynamic> toJson() => {
        "hour": hour,
        "minute": minute,
        "second": second,
        "nano": nano,
      };
}
