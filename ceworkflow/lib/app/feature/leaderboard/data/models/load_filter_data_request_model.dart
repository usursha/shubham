// To parse this JSON data, do
//
//     final loadFilterDataRequestModel = loadFilterDataRequestModelFromJson(jsonString);

import 'dart:convert';

LoadFilterDataRequestModel loadFilterDataRequestModelFromJson(String str) => LoadFilterDataRequestModel.fromJson(json.decode(str));

String loadFilterDataRequestModelToJson(LoadFilterDataRequestModel data) => json.encode(data.toJson());

class LoadFilterDataRequestModel {
  String selectedZone;
  String selectedState;
  String selectedCity;
  String role;

  LoadFilterDataRequestModel({
    required this.selectedZone,
    required this.selectedState,
    required this.selectedCity,
    required this.role,
  });

  factory LoadFilterDataRequestModel.fromJson(Map<String, dynamic> json) => LoadFilterDataRequestModel(
    selectedZone: json["selectedZone"],
    selectedState: json["selectedState"],
    selectedCity: json["selectedCity"],
    role: json["role"],
  );

  Map<String, dynamic> toJson() => {
    "selectedZone": selectedZone,
    "selectedState": selectedState,
    "selectedCity": selectedCity,
    "role": role,
  };
}
