// To parse this JSON data, do
//
//     final machineCountResponse = machineCountResponseFromJson(jsonString);

import 'dart:convert';

MachineCountResponse machineCountResponseFromJson(String str) =>
    MachineCountResponse.fromJson(json.decode(str));

String machineCountResponseToJson(MachineCountResponse data) =>
    json.encode(data.toJson());

class MachineCountResponse {
  final int? upAtmCount;
  final int? downAtmCount;
  final int? totalAtmCount;

  MachineCountResponse({
    this.upAtmCount,
    this.downAtmCount,
    this.totalAtmCount,
  });

  factory MachineCountResponse.fromJson(Map<String, dynamic> json) =>
      MachineCountResponse(
        upAtmCount: json["upAtmCount"],
        downAtmCount: json["downAtmCount"],
        totalAtmCount: json["totalAtmCount"],
      );

  Map<String, dynamic> toJson() => {
        "upAtmCount": upAtmCount,
        "downAtmCount": downAtmCount,
        "totalAtmCount": totalAtmCount,
      };
}
