// To parse this JSON data, do
//
//     final userDetailsUpdateRequestModel = userDetailsUpdateRequestModelFromJson(jsonString);

import 'dart:convert';

UserDetailsUpdateRequestModel userDetailsUpdateRequestModelFromJson(
        String str) =>
    UserDetailsUpdateRequestModel.fromJson(json.decode(str));

String userDetailsUpdateRequestModelToJson(
        UserDetailsUpdateRequestModel data) =>
    json.encode(data.toJson());

class UserDetailsUpdateRequestModel {
  String? username;
  String? firstName;
  String? lastName;
  String? email;
  List<String> groupName;
  Attributes attributes;

  UserDetailsUpdateRequestModel({
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.groupName,
    required this.attributes,
  });

  factory UserDetailsUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      UserDetailsUpdateRequestModel(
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
