// To parse this JSON data, do
//
//     final submitCeMappingResponseModel = submitCeMappingResponseModelFromJson(jsonString);

import 'dart:convert';

List<SubmitCeMappingResponseModel> submitCeMappingResponseModelFromJson(
        String str) =>
    List<SubmitCeMappingResponseModel>.from(
        json.decode(str).map((x) => SubmitCeMappingResponseModel.fromJson(x)));

String submitCeMappingResponseModelToJson(
        List<SubmitCeMappingResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SubmitCeMappingResponseModel {
  int srno;
  String message;
  String dataMessage;

  SubmitCeMappingResponseModel({
    required this.srno,
    required this.message,
    required this.dataMessage,
  });

  factory SubmitCeMappingResponseModel.fromJson(Map<String, dynamic> json) =>
      SubmitCeMappingResponseModel(
        srno: json["srno"],
        message: json["message"],
        dataMessage: json["dataMessage"],
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "message": message,
        "dataMessage": dataMessage,
      };
}
