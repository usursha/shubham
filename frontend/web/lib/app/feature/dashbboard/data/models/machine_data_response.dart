// To parse this JSON data, do
//
//     final machinesDataResponse = machinesDataResponseFromJson(jsonString);

import 'dart:convert';

MachinesDataResponse machinesDataResponseFromJson(String str) => MachinesDataResponse.fromJson(json.decode(str));

String machinesDataResponseToJson(MachinesDataResponse data) => json.encode(data.toJson());

class MachinesDataResponse {
  int downAtm;
  int upAtm;
  int totalAtm;

  MachinesDataResponse({
    required this.downAtm,
    required this.upAtm,
    required this.totalAtm,
  });

  factory MachinesDataResponse.fromJson(Map<String, dynamic> json) => MachinesDataResponse(
    downAtm: json["downAtm"],
    upAtm: json["upAtm"],
    totalAtm: json["totalAtm"],
  );

  Map<String, dynamic> toJson() => {
    "downAtm": downAtm,
    "upAtm": upAtm,
    "totalAtm": totalAtm,
  };
}
