// To parse this JSON data, do
//
//     final modifyCeMappingDataRequestModel = modifyCeMappingDataRequestModelFromJson(jsonString);

import 'dart:convert';

ModifyCeMappingDataRequestModel modifyCeMappingDataRequestModelFromJson(String str) => ModifyCeMappingDataRequestModel.fromJson(json.decode(str));

String modifyCeMappingDataRequestModelToJson(ModifyCeMappingDataRequestModel data) => json.encode(data.toJson());

class ModifyCeMappingDataRequestModel {
  String ceUserId;

  ModifyCeMappingDataRequestModel({
    required this.ceUserId,
  });

  factory ModifyCeMappingDataRequestModel.fromJson(Map<String, dynamic> json) => ModifyCeMappingDataRequestModel(
        ceUserId: json["ceUserId"],
      );

  Map<String, dynamic> toJson() => {
        "ceUserId": ceUserId,
      };
}
