// To parse this JSON data, do
//
//     final createTicketResponseModel = createTicketResponseModelFromJson(jsonString);

import 'dart:convert';

CreateTicketResponseModel createTicketResponseModelFromJson(dynamic str) => CreateTicketResponseModel.fromJson(str);

String createTicketResponseModelToJson(CreateTicketResponseModel data) => json.encode(data.toJson());

class CreateTicketResponseModel {
  String statusCode;
  String message;

  CreateTicketResponseModel({
    required this.statusCode,
    required this.message,
  });

  factory CreateTicketResponseModel.fromJson(Map<String, dynamic> json) => CreateTicketResponseModel(
    statusCode: json["statusCode"],
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "message": message,
  };
}
