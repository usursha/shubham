// To parse this JSON data, do
//
//     final etaTravelModel = etaTravelModelFromJson(jsonString);

import 'dart:convert';

EtaTravelModel etaTravelModelFromJson(String str) =>
    EtaTravelModel.fromJson(json.decode(str));

String etaTravelModelToJson(EtaTravelModel data) => json.encode(data.toJson());

class EtaTravelModel {
  String owner;
  String customerRemark;
  String internalRemark;
  String travelEtaDate;
  String travelEtaTime;
  int travelDuration;
  String travelEtaDateResolve;
  int travelDurationResolve;

  EtaTravelModel({
    required this.owner,
    required this.customerRemark,
    required this.internalRemark,
    required this.travelEtaDate,
    required this.travelEtaTime,
    required this.travelDuration,
    required this.travelEtaDateResolve,
    required this.travelDurationResolve,
  });

  factory EtaTravelModel.fromJson(Map<String, dynamic> json) => EtaTravelModel(
        owner: json["owner"],
        customerRemark: json["customerRemark"],
        internalRemark: json["internalRemark"],
        travelEtaDate: json["travelEtaDate"],
        travelEtaTime: json["travelEtaTime"],
        travelDuration: json["travelDuration"],
        travelEtaDateResolve: json["travelEtaDateResolve"],
        travelDurationResolve: json["travelDurationResolve"],
      );

  Map<String, dynamic> toJson() => {
        "owner": owner,
        "customerRemark": customerRemark,
        "internalRemark": internalRemark,
        "travelEtaDate": travelEtaDate,
        "travelEtaTime": travelEtaTime,
        "travelDuration": travelDuration,
        "travelEtaDateResolve": travelEtaDateResolve,
        "travelDurationResolve": travelDurationResolve,
      };
}
