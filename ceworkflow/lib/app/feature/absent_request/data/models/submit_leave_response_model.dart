// To parse this JSON data, do
//
//     final submitLeaveResponseModel = submitLeaveResponseModelFromJson(jsonString);

import 'dart:convert';

SubmitLeaveResponseModel submitLeaveResponseModelFromJson(String str) => SubmitLeaveResponseModel.fromJson(json.decode(str));

String submitLeaveResponseModelToJson(SubmitLeaveResponseModel data) => json.encode(data.toJson());

class SubmitLeaveResponseModel {
  String message;
  int requestId;

  SubmitLeaveResponseModel({
    required this.message,
    required this.requestId,
  });

  factory SubmitLeaveResponseModel.fromJson(Map<String, dynamic> json) => SubmitLeaveResponseModel(
        message: json["message"] ?? "",
        requestId: json["requestId"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "requestId": requestId,
      };
}
