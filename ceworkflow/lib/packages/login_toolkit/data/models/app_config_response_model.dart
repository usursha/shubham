// To parse this JSON data, do
//
//     final appConfigResponseModel = appConfigResponseModelFromJson(jsonString);

import 'dart:convert';

AppConfigResponseModel appConfigResponseModelFromJson(dynamic str) => AppConfigResponseModel.fromJson(str);

String appConfigResponseModelToJson(AppConfigResponseModel data) => json.encode(data.toJson());

class AppConfigResponseModel {
  int responseCode;
  String message;
  AppConfigData data;
  dynamic error;
  DateTime timeStamp;

  AppConfigResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
    required this.error,
    required this.timeStamp,
  });

  factory AppConfigResponseModel.fromJson(Map<String, dynamic> json) => AppConfigResponseModel(
    responseCode: json["responseCode"],
    message: json["message"],
    data: AppConfigData.fromJson(json["data"]),
    error: json["error"],
    timeStamp: DateTime.parse(json["timeStamp"]),
  );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "message": message,
    "data": data.toJson(),
    "error": error,
    "timeStamp": timeStamp.toIso8601String(),
  };
}

class AppConfigData {
  String version;
  String apkUrl;
  int locationFrequency;
  int apiFrequency;
  bool enableLog;
  bool enableScreenshot;
  bool enableDeveloperMode;
  int maximumFileSize;
  int ticketMaximumFileUpload;
  String createdDate;

  AppConfigData({
    required this.version,
    required this.apkUrl,
    required this.locationFrequency,
    required this.apiFrequency,
    required this.enableLog,
    required this.enableScreenshot,
    required this.enableDeveloperMode,
    required this.maximumFileSize,
    required this.ticketMaximumFileUpload,
    required this.createdDate,
  });

  factory AppConfigData.fromJson(Map<String, dynamic> json) => AppConfigData(
    version: json["version"],
    apkUrl: json["apkUrl"],
    locationFrequency: json["locationFrequency"],
    apiFrequency: json["apiFrequency"],
    enableLog: json["enableLog"],
    enableScreenshot: json["enableScreenshot"],
    enableDeveloperMode: json["enableDeveloperMode"],
    maximumFileSize: json["maximumFileSize"],
    ticketMaximumFileUpload: json["ticketMaximumFileUpload"],
    createdDate: json["createdDate"],
  );

  Map<String, dynamic> toJson() => {
    "version": version,
    "apkUrl": apkUrl,
    "locationFrequency": locationFrequency,
    "apiFrequency": apiFrequency,
    "enableLog": enableLog,
    "enableScreenshot": enableScreenshot,
    "enableDeveloperMode": enableDeveloperMode,
    "maximumFileSize": maximumFileSize,
    "ticketMaximumFileUpload": ticketMaximumFileUpload,
    "createdDate": createdDate,
  };
}
