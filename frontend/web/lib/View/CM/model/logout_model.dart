import 'dart:convert';

LogoutModel logoutModelFromJson(String str) =>
    LogoutModel.fromJson(json.decode(str));

String logoutModelToJson(LogoutModel data) => json.encode(data.toJson());

class LogoutModel {
  int responseCode;
  String message;
  //String data;

  LogoutModel({
    required this.responseCode,
    required this.message,
    // required this.data,
  });

  factory LogoutModel.fromJson(Map<String, dynamic> json) => LogoutModel(
        responseCode: json["code"],
        message: json["message"],
        //data: json["data"],
      );

  Map<String, dynamic> toJson() => {
        "code": responseCode,
        "message": message,
        // "data": data,
      };
}

class Data {
  int code;
  String message;

  Data({
    required this.code,
    required this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        code: json["code"],
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "message": message,
      };
}
