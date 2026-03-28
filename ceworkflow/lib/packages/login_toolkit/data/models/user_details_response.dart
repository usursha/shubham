// To parse this JSON data, do
//
//     final userDetailsResponse = userDetailsResponseFromJson(jsonString);

import 'dart:convert';

UserDetailsResponse userDetailsResponseFromJson(String str) => UserDetailsResponse.fromJson(json.decode(str));

String userDetailsResponseToJson(UserDetailsResponse data) => json.encode(data.toJson());

class UserDetailsResponse {
  // String firstName;
  // String lastName;
  // String email;
  // String loggedInUsername;
  int? responseCode;
  String? message;
  Data? data;


  UserDetailsResponse({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory UserDetailsResponse.fromJson(Map<String, dynamic> json) => UserDetailsResponse(
    responseCode: json["responseCode"],
    message: json["message"],
    data: json["data"] != null ? Data.fromJson(json['data']) : null,
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data,
  };
}

class Data{
  String? username;
  String? mobileNo;
  String? firstName;
  String? lastName;
  String? employeeCode;
  String? circleArea;
  String? userEmail;
  String? zone;
  int? isScreenEnable;
  int? isLogEnable;

  Data(
      {this.username,
        this.mobileNo,
        this.firstName,
        this.lastName,
        this.employeeCode,
        this.circleArea,
        this.userEmail,
        this.zone,
        this.isScreenEnable,
        this.isLogEnable
      });

  factory Data.fromJson(Map<String, dynamic> json) =>Data(

      username : json['username'],
      mobileNo : json['mobileNo'],
      firstName : json['firstName'],
  lastName : json['lastName'],
  employeeCode : json['employeeCode'],
  circleArea : json['circleArea'],
  userEmail : json['userEmail'],
  zone : json['zone'],
  isScreenEnable : json['isScreenEnable'] ??  0,
  isLogEnable: json['isLogEnable'] ?? 0
  );

  Map<String, dynamic> toJson()=> {
    'username' : this.username,
    'mobileNo' : this.mobileNo,
    'firstName' : this.firstName,
    'lastName' : this.lastName,
    'employeeCode' : this.employeeCode,
    'circleArea' : this.circleArea,
    'userEmail' : this.userEmail,
    'zone': this.zone,
    'isScreenEnable': this.isScreenEnable,
    'isLogEnable' : this.isLogEnable
  };

}
