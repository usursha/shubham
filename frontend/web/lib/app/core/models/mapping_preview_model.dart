// To parse this JSON data, do
//
//     final ceMappingPreviewModel = ceMappingPreviewModelFromJson(jsonString);

import 'dart:convert';

CeMappingPreviewModel ceMappingPreviewModelFromJson(String str) => CeMappingPreviewModel.fromJson(json.decode(str));

String ceMappingPreviewModelToJson(CeMappingPreviewModel data) => json.encode(data.toJson());

class CeMappingPreviewModel {
  int totalAtm;
  int mappedAtm;
  List<CeAtmMappedList> ceAtmMappedList;

  CeMappingPreviewModel({
    required this.totalAtm,
    required this.mappedAtm,
    required this.ceAtmMappedList,
  });

  factory CeMappingPreviewModel.fromJson(Map<String, dynamic> json) => CeMappingPreviewModel(
        totalAtm: json["total_atm"],
        mappedAtm: json["mapped_atm"],
        ceAtmMappedList: List<CeAtmMappedList>.from(json["ce_atm_mapped_list"].map((x) => CeAtmMappedList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "total_atm": totalAtm,
        "mapped_atm": mappedAtm,
        "ce_atm_mapped_list": List<dynamic>.from(ceAtmMappedList.map((x) => x.toJson())),
      };
}

class CeAtmMappedList {
  int mappedAtmCount;
  String ceName;
  String atms;
  int? ceId;
  List<String> atmList;

  CeAtmMappedList({
    required this.mappedAtmCount,
    required this.ceName,
    required this.atms,
    this.ceId,
    this.atmList = const [],
  });

  factory CeAtmMappedList.fromJson(Map<String, dynamic> json) => CeAtmMappedList(
        mappedAtmCount: json["mapped_atm_count"],
        ceName: json["ce_name"],
        atms: json["atms"],
        ceId: json["ceId"],
        atmList: json["atmList"],
      );

  Map<String, dynamic> toJson() => {
        "mapped_atm_count": mappedAtmCount,
        "ce_name": ceName,
        "atms": atms,
        "ceId": ceId,
        "atmList": atmList,
      };
}
