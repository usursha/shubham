import 'dart:convert';

SignInRequestModel signInRequestModelFromJson(String str) =>
    SignInRequestModel.fromJson(json.decode(str));

String signInRequestModelToJson(SignInRequestModel data) =>
    json.encode(data.toJson());

class SignInRequestModel {
  String username;
  String password;
  String token;

  SignInRequestModel({
    required this.username,
    required this.password,
    required this.token,
  });

  factory SignInRequestModel.fromJson(Map<String, dynamic> json) =>
      SignInRequestModel(
        username: json["username"],
        password: json["password"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "password": password,
        "token": token,
      };
}
