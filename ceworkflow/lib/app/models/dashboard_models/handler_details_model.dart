// To parse this JSON data, do
//
//     final handlerDetailsResponse = handlerDetailsResponseFromJson(jsonString);

import 'dart:convert';

HandlerDetailsResponse handlerDetailsResponseFromJson(dynamic str) =>
    HandlerDetailsResponse.fromJson(str);

String handlerDetailsResponseToJson(HandlerDetailsResponse data) =>
    json.encode(data.toJson());

class HandlerDetailsResponse {
  int? srNo;
  String? handlerId;
  String? mobileNo;

  HandlerDetailsResponse({
    this.srNo,
    this.handlerId,
    this.mobileNo,
  });

  factory HandlerDetailsResponse.fromJson(Map<String, dynamic> json) =>
      HandlerDetailsResponse(
        srNo: json["srNo"],
        handlerId: json["handlerId"],
        mobileNo: json["mobileNo"],
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "handlerId": handlerId,
        "mobileNo": mobileNo,
      };
}
