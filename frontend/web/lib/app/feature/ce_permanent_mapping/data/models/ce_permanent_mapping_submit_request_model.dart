// To parse this JSON data, do
//
//     final cePermanentMappingSubmitMappingRequestModel = cePermanentMappingSubmitMappingRequestModelFromJson(jsonString);

import 'dart:convert';

CePermanentMappingSubmitMappingRequestModel cePermanentMappingSubmitMappingRequestModelFromJson(String str) =>
    CePermanentMappingSubmitMappingRequestModel.fromJson(json.decode(str));

String cePermanentMappingSubmitMappingRequestModelToJson(CePermanentMappingSubmitMappingRequestModel data) => json.encode(data.toJson());

class CePermanentMappingSubmitMappingRequestModel {
  int leaveId;
  String mappedType;
  List<MappingList> mappingList;

  CePermanentMappingSubmitMappingRequestModel({
    required this.leaveId,
    required this.mappedType,
    required this.mappingList,
  });

  factory CePermanentMappingSubmitMappingRequestModel.fromJson(Map<String, dynamic> json) => CePermanentMappingSubmitMappingRequestModel(
        leaveId: json["leave_id"],
        mappedType: json["mappedType"],
        mappingList: List<MappingList>.from(json["mapping_list"].map((x) => MappingList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "leave_id": leaveId,
        "mappedType": mappedType,
        "mapping_list": List<dynamic>.from(mappingList.map((x) => x.toJson())),
      };
}

class MappingList {
  int primaryCeId;
  int mappedCeId;
  String ceName;
  String atms;

  MappingList({
    required this.primaryCeId,
    required this.mappedCeId,
    required this.ceName,
    required this.atms,
  });

  factory MappingList.fromJson(Map<String, dynamic> json) => MappingList(
        primaryCeId: json["primaryCeId"],
        mappedCeId: json["mappedCeId"],
        ceName: json["ce_name"],
        atms: json["atms"],
      );

  Map<String, dynamic> toJson() => {
        "primaryCeId": primaryCeId,
        "mappedCeId": mappedCeId,
        "ce_name": ceName,
        "atms": atms,
      };
}
