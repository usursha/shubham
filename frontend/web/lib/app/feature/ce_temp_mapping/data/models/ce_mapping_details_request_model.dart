import 'dart:convert';

CeTempMappingDetailsRequestModel ceTempMappingDetailsRequestModelFromJson(String str) => CeTempMappingDetailsRequestModel.fromJson(json.decode(str));

String ceTempMappingDetailsRequestModelToJson(CeTempMappingDetailsRequestModel data) => json.encode(data.toJson());

class CeTempMappingDetailsRequestModel {
  String? excludeCEUsername;

  CeTempMappingDetailsRequestModel({
    required this.excludeCEUsername,
  });

  factory CeTempMappingDetailsRequestModel.fromJson(Map<String, dynamic> json) => CeTempMappingDetailsRequestModel(
    excludeCEUsername: json["excludeCEUsername"],
  );

  Map<String, dynamic> toJson() => {
    "excludeCEUsername": excludeCEUsername
  };
}