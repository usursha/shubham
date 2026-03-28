// To parse this JSON data, do
//
//     final noOfCeResponse = noOfCeResponseFromJson(jsonString);

import 'dart:convert';

NoOfCeResponse noOfCeResponseFromJson(String str) =>
    NoOfCeResponse.fromJson(json.decode(str));

String noOfCeResponseToJson(NoOfCeResponse data) => json.encode(data.toJson());

class NoOfCeResponse {
  dynamic currentUptime;
  dynamic atmStatusDto;
  NumberOfCeDto numberOfCeDto;

  NoOfCeResponse({
    required this.currentUptime,
    required this.atmStatusDto,
    required this.numberOfCeDto,
  });

  factory NoOfCeResponse.fromJson(Map<String, dynamic> json) => NoOfCeResponse(
        currentUptime: json["currentUptime"],
        atmStatusDto: json["atmStatusDto"],
        numberOfCeDto: NumberOfCeDto.fromJson(json["numberOfCeDto"]),
      );

  Map<String, dynamic> toJson() => {
        "currentUptime": currentUptime,
        "atmStatusDto": atmStatusDto,
        "numberOfCeDto": numberOfCeDto.toJson(),
      };
}

class NumberOfCeDto {
  int? id;
  String? totalNoCe;
  String? activeCe;
  String? inactiveCe;

  NumberOfCeDto({
    required this.id,
    required this.totalNoCe,
    required this.activeCe,
    required this.inactiveCe,
  });

  factory NumberOfCeDto.fromJson(Map<String, dynamic> json) => NumberOfCeDto(
        id: json["id"] ?? 0,
        totalNoCe: json["totalNoCe"] ?? "",
        activeCe: json["activeCe"] ?? "",
        inactiveCe: json["inactiveCe"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id ?? 0,
        "totalNoCe": totalNoCe ?? "",
        "activeCe": activeCe ?? "",
        "inactiveCe": inactiveCe ?? "",
      };
}
