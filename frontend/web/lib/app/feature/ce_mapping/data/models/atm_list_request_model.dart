// To parse this JSON data, do
//
//     final atmListRequestModel = atmListRequestModelFromJson(jsonString);

import 'dart:convert';

AtmListRequestModel atmListRequestModelFromJson(String str) =>
    AtmListRequestModel.fromJson(json.decode(str));

String atmListRequestModelToJson(AtmListRequestModel data) =>
    json.encode(data.toJson());

class AtmListRequestModel {
  String ceUserId;

  AtmListRequestModel({
    required this.ceUserId,
  });

  factory AtmListRequestModel.fromJson(Map<String, dynamic> json) =>
      AtmListRequestModel(
        ceUserId: json["ceUserId"],
      );

  Map<String, dynamic> toJson() => {
        "ceUserId": ceUserId,
      };
}
