// To parse this JSON data, do
//
//     final ceMappingListResponseModel = ceMappingListResponseModelFromJson(jsonString);

import 'dart:convert';

CeMappingListResponseModel ceMappingListResponseModelFromJson(String str) => CeMappingListResponseModel.fromJson(json.decode(str));

String ceMappingListResponseModelToJson(CeMappingListResponseModel data) => json.encode(data.toJson());

class CeMappingListResponseModel {
  String? id;
  List<CeMappingDetailsList>? ceMappingDetailsList;

  CeMappingListResponseModel({
    this.id,
    this.ceMappingDetailsList,
  });

  factory CeMappingListResponseModel.fromJson(Map<String, dynamic> json) => CeMappingListResponseModel(
    id: json["id"],
    ceMappingDetailsList: json["ceMappingDetailsList"] == null ? [] : List<CeMappingDetailsList>.from(json["ceMappingDetailsList"]!.map((x) => CeMappingDetailsList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "ceMappingDetailsList": ceMappingDetailsList == null ? [] : List<dynamic>.from(ceMappingDetailsList!.map((x) => x.toJson())),
  };
}

class CeMappingDetailsList {
  String? atmId;
  String? bankName;
  String? address;
  String? assignedCe;
  String? distFromBase;
  int? status;

  CeMappingDetailsList({
    this.atmId,
    this.bankName,
    this.address,
    this.assignedCe,
    this.distFromBase,
    this.status,
  });

  factory CeMappingDetailsList.fromJson(Map<String, dynamic> json) => CeMappingDetailsList(
    atmId: json["atm_id"],
    bankName: json["bank_name"],
    address: json["address"],
    assignedCe: json["assigned_ce"],
    distFromBase: json["dist_from_base"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "atm_id": atmId,
    "bank_name": bankName,
    "address": address,
    "assigned_ce": assignedCe,
    "dist_from_base": distFromBase,
    "status": status,
  };
}
