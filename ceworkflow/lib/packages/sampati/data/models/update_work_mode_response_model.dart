// To parse this JSON data, do
//
//     final updateWorkModeResponseModel = updateWorkModeResponseModelFromJson(jsonString);

import 'dart:convert';

UpdateWorkModeResponseModel updateWorkModeResponseModelFromJson(dynamic str) => UpdateWorkModeResponseModel.fromJson(str);

String updateWorkModeResponseModelToJson(UpdateWorkModeResponseModel data) => json.encode(data.toJson());

class UpdateWorkModeResponseModel {
  int responseCode;
  String message;
  UpdateWorkModeData data;

  UpdateWorkModeResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory UpdateWorkModeResponseModel.fromJson(Map<String, dynamic> json) => UpdateWorkModeResponseModel(
    responseCode: json["responseCode"],
    message: json["message"],
    data: UpdateWorkModeData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data.toJson(),
  };
}

class UpdateWorkModeData {
  String message;

  UpdateWorkModeData({
    required this.message,
  });

  factory UpdateWorkModeData.fromJson(Map<String, dynamic> json) => UpdateWorkModeData(
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
  };
}
