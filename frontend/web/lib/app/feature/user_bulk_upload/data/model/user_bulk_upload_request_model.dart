// To parse this JSON data, do
//
//     final userBulkUploadRequestModel = userBulkUploadRequestModelFromJson(jsonString);

import 'dart:convert';

List<UserBulkUploadRequestModel> userBulkUploadRequestModelFromJson(
        String str) =>
    List<UserBulkUploadRequestModel>.from(
        json.decode(str).map((x) => UserBulkUploadRequestModel.fromJson(x)));

String userBulkUploadRequestModelToJson(
        List<UserBulkUploadRequestModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UserBulkUploadRequestModel {
  String? username;
  String? firstName;
  String? lastName;
  String? email;
  List<String> groupName;
  Attributes attributes;

  UserBulkUploadRequestModel({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.groupName,
    required this.attributes,
  });

  factory UserBulkUploadRequestModel.fromJson(Map<String, dynamic> json) =>
      UserBulkUploadRequestModel(
        username: json["username"] ?? "",
        firstName: json["firstName"] ?? "",
        lastName: json["lastName"] ?? "",
        email: json["email"] ?? "",
        groupName: List<String>.from(json["groupName"].map((x) => x)),
        attributes: Attributes.fromJson(json["attributes"]),
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "groupName": List<dynamic>.from(groupName.map((x) => x)),
        "attributes": attributes.toJson(),
      };
}

class Attributes {
  List<String> mobile;

  Attributes({
    required this.mobile,
  });

  factory Attributes.fromJson(Map<String, dynamic> json) => Attributes(
        mobile: List<String>.from(json["Mobile"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "Mobile": List<dynamic>.from(mobile.map((x) => x)),
      };
}
