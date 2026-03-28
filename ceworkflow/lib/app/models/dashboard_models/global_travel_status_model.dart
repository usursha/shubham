// To parse this JSON data, do
//
//     final globalTravelStatusResponse = globalTravelStatusResponseFromJson(jsonString);

import 'dart:convert';

GlobalTravelStatusResponse globalTravelStatusResponseFromJson(dynamic str) =>
    GlobalTravelStatusResponse.fromJson(str);

String globalTravelStatusResponseToJson(GlobalTravelStatusResponse data) =>
    json.encode(data.toJson());

class GlobalTravelStatusResponse {
  int? isTravelling;

  GlobalTravelStatusResponse({
    this.isTravelling,
  });

  factory GlobalTravelStatusResponse.fromJson(Map<String, dynamic> json) =>
      GlobalTravelStatusResponse(
        isTravelling: json["isTravelling"],
      );

  Map<String, dynamic> toJson() => {
        "isTravelling": isTravelling,
      };
}
