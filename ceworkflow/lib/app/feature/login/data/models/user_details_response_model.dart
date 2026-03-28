// To parse this JSON data, do
//
//     final userDetailsResponseModel = userDetailsResponseModelFromJson(jsonString);

import 'dart:convert';

UserDetailsResponseModel userDetailsResponseModelFromJson(String str) => UserDetailsResponseModel.fromJson(json.decode(str));

String userDetailsResponseModelToJson(UserDetailsResponseModel data) => json.encode(data.toJson());

class UserDetailsResponseModel {
  String username;
  String mobileNo;
  String firstName;
  String lastName;
  String employeeCode;
  String circleArea;
  String userEmail;
  String zone;
  int isScreenEnable;
  int isLogEnable;

  UserDetailsResponseModel({
    required this.username,
    required this.mobileNo,
    required this.firstName,
    required this.lastName,
    required this.employeeCode,
    required this.circleArea,
    required this.userEmail,
    required this.zone,
    required this.isScreenEnable,
    required this.isLogEnable,
  });

  factory UserDetailsResponseModel.fromJson(Map<String, dynamic> json) => UserDetailsResponseModel(
    username: json["username"],
    mobileNo: json["mobileNo"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    employeeCode: json["employeeCode"],
    circleArea: json["circleArea"],
    userEmail: json["userEmail"],
    zone: json["zone"],
    isScreenEnable: json["isScreenEnable"],
    isLogEnable: json["isLogEnable"],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "mobileNo": mobileNo,
    "firstName": firstName,
    "lastName": lastName,
    "employeeCode": employeeCode,
    "circleArea": circleArea,
    "userEmail": userEmail,
    "zone": zone,
    "isScreenEnable": isScreenEnable,
    "isLogEnable": isLogEnable,
  };
}
