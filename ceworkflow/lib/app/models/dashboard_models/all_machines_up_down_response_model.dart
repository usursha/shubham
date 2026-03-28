// To parse this JSON data, do
//
//     final allMachinesUpDownResponseModel = allMachinesUpDownResponseModelFromJson(jsonString);

import 'dart:convert';

AllMachinesUpDownResponseModel allMachinesUpDownResponseModelFromJson(dynamic str) => AllMachinesUpDownResponseModel.fromJson(str);

String allMachinesUpDownResponseModelToJson(AllMachinesUpDownResponseModel data) => json.encode(data.toJson());

class AllMachinesUpDownResponseModel {
  int downAtm;
  int upAtm;
  int totalAtm;

  AllMachinesUpDownResponseModel({
    required this.downAtm,
    required this.upAtm,
    required this.totalAtm,
  });

  factory AllMachinesUpDownResponseModel.fromJson(Map<String, dynamic> json) => AllMachinesUpDownResponseModel(
    downAtm: json["downAtm"] ?? 0,
    upAtm: json["upAtm"] ?? 0,
    totalAtm: json["totalAtm"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "downAtm": downAtm,
    "upAtm": upAtm,
    "totalAtm": totalAtm,
  };
}
