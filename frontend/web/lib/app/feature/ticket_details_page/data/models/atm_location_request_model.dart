// To parse this JSON data, do
//
//     final atmLocationRequestModel = atmLocationRequestModelFromJson(jsonString);

import 'dart:convert';

AtmLocationRequestModel atmLocationRequestModelFromJson(String str) =>
    AtmLocationRequestModel.fromJson(json.decode(str));

String atmLocationRequestModelToJson(AtmLocationRequestModel data) =>
    json.encode(data.toJson());

class AtmLocationRequestModel {
  String userName;
  String atmId;
  String ticketNumber;

  AtmLocationRequestModel({
    required this.userName,
    required this.atmId,
    required this.ticketNumber,
  });

  factory AtmLocationRequestModel.fromJson(Map<String, dynamic> json) =>
      AtmLocationRequestModel(
        userName: json["userName"],
        atmId: json["atmId"],
        ticketNumber: json["ticketNumber"],
      );

  Map<String, dynamic> toJson() => {
        "userName": userName,
        "atmId": atmId,
        "ticketNumber": ticketNumber,
      };
}
