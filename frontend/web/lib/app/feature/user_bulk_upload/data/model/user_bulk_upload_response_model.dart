// To parse this JSON data, do
//
//     final userBulkUploadResponseModel = userBulkUploadResponseModelFromJson(jsonString);

import 'dart:convert';

List<UserBulkUploadResponseModel> userBulkUploadResponseModelFromJson(
        String str) =>
    List<UserBulkUploadResponseModel>.from(
        json.decode(str).map((x) => UserBulkUploadResponseModel.fromJson(x)));

String userBulkUploadResponseModelToJson(
        List<UserBulkUploadResponseModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserBulkUploadResponseModel {
  String? username;
  String? firstName;
  String? lastName;
  String? email;
  String? groupName;
  String? mobile;
  int? statusCode;
  String? status;

  UserBulkUploadResponseModel({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.groupName,
    required this.mobile,
    required this.statusCode,
    required this.status,
  });

  factory UserBulkUploadResponseModel.fromJson(Map<String, dynamic> json) =>
      UserBulkUploadResponseModel(
        username: json["username"] ?? "",
        firstName: json["firstName"] ?? "",
        lastName: json["lastName"] ?? "",
        email: json["email"] ?? "",
        groupName: json["groupName"] ?? "",
        mobile: json["mobile"] ?? "",
        statusCode: json["statusCode"] ?? 0,
        status: json["status"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "groupName": groupName,
        "mobile": mobile,
        "statusCode": statusCode,
        "status": status,
      };
}
