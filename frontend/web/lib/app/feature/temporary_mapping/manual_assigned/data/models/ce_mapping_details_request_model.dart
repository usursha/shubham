// To parse this JSON data, do
//
//     final ceMappingListRequestModel = ceMappingListRequestModelFromJson(jsonString);

import 'dart:convert';

CeMappingListRequestModel ceMappingListRequestModelFromJson(String str) => CeMappingListRequestModel.fromJson(json.decode(str));

String ceMappingListRequestModelToJson(CeMappingListRequestModel data) => json.encode(data.toJson());

class CeMappingListRequestModel {
  String? ceUser;

  CeMappingListRequestModel({
    this.ceUser,
  });

  factory CeMappingListRequestModel.fromJson(Map<String, dynamic> json) => CeMappingListRequestModel(
    ceUser: json["ce_user"],
  );

  Map<String, dynamic> toJson() => {
    "ce_user": ceUser,
  };
}
