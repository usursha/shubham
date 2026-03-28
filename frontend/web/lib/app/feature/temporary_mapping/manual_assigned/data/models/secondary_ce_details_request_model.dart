// To parse this JSON data, do
//
//     final secondaryCeDetailsRequestModel = secondaryCeDetailsRequestModelFromJson(jsonString);

import 'dart:convert';

SecondaryCeDetailsRequestModel secondaryCeDetailsRequestModelFromJson(String str) => SecondaryCeDetailsRequestModel.fromJson(json.decode(str));

String secondaryCeDetailsRequestModelToJson(SecondaryCeDetailsRequestModel data) => json.encode(data.toJson());

class SecondaryCeDetailsRequestModel {
  String secondaryCeName;

  SecondaryCeDetailsRequestModel({
    required this.secondaryCeName,
  });

  factory SecondaryCeDetailsRequestModel.fromJson(Map<String, dynamic> json) => SecondaryCeDetailsRequestModel(
    secondaryCeName: json["secondary_ce_name"],
  );

  Map<String, dynamic> toJson() => {
    "secondary_ce_name": secondaryCeName,
  };
}
