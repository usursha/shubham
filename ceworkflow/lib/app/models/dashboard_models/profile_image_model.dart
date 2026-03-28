// To parse this JSON data, do
//
//     final profileImageResponse = profileImageResponseFromJson(jsonString);

import 'dart:convert';

ProfileImageResponse profileImageResponseFromJson(dynamic str) => ProfileImageResponse.fromJson(str);

String profileImageResponseToJson(ProfileImageResponse data) => json.encode(data.toJson());

class ProfileImageResponse {
  int responseCode;
  dynamic message;
  Data data;
  dynamic error;
  int errorNumber;
  dynamic timestamp;

  ProfileImageResponse({
    required this.responseCode,
    required this.message,
    required this.data,
    required this.error,
    required this.errorNumber,
    required this.timestamp,
  });

  factory ProfileImageResponse.fromJson(Map<String, dynamic> json) => ProfileImageResponse(
    responseCode: json["responseCode"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
    error: json["error"],
    errorNumber: json["errorNumber"],
    timestamp: json["timestamp"],
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data.toJson(),
    "error": error,
    "errorNumber": errorNumber,
    "timestamp": timestamp,
  };
}

class Data {
  dynamic createdBy;
  dynamic createdAt;
  dynamic modifiedBy;
  dynamic modifiedAt;
  String? imageId;

  Data({
    required this.createdBy,
    required this.createdAt,
    required this.modifiedBy,
    required this.modifiedAt,
    required this.imageId,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    createdBy: json["createdBy"],
    createdAt: json["createdAt"],
    modifiedBy: json["modifiedBy"],
    modifiedAt: json["modifiedAt"],
    imageId: json["imageId"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "createdBy": createdBy,
    "createdAt": createdAt,
    "modifiedBy": modifiedBy,
    "modifiedAt": modifiedAt,
    "imageId": imageId,
  };
}
