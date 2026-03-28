// To parse this JSON data, do
//
//     final checkClosureResponseModel = checkClosureResponseModelFromJson(jsonString);

import 'dart:convert';

CheckClosureResponseModel checkClosureResponseModelFromJson(dynamic str) => CheckClosureResponseModel.fromJson(str);

String checkClosureResponseModelToJson(CheckClosureResponseModel data) => json.encode(data.toJson());

class CheckClosureResponseModel {
  int responseCode;
  String message;
  Data data;
  dynamic error;
  dynamic timeStamp;

  CheckClosureResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
    required this.error,
    required this.timeStamp,
  });

  factory CheckClosureResponseModel.fromJson(Map<String, dynamic> json) => CheckClosureResponseModel(
    responseCode: json["responseCode"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
    error: json["error"],
    timeStamp: json["timeStamp"],
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data.toJson(),
    "error": error,
    "timeStamp": timeStamp,
  };
}

class Data {
  String message;
  int isClosed;

  Data({
    required this.message,
    required this.isClosed,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    message: json["message"],
    isClosed: json["isClosed"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "isClosed": isClosed,
  };
}
