// To parse this JSON data, do
//
//     final appConfigScreenResponseModel = appConfigScreenResponseModelFromJson(jsonString);

import 'dart:convert';

AppConfigScreenResponseModel appConfigScreenResponseModelFromJson(String str) => AppConfigScreenResponseModel.fromJson(json.decode(str));

String appConfigScreenResponseModelToJson(AppConfigScreenResponseModel data) => json.encode(data.toJson());

class AppConfigScreenResponseModel {
  String version;
  String apkUrl;
  int locationFrequency;
  int apiFrequency;
  bool enableLog;
  bool enableScreenshot;
  bool enableDeveloperMode;
  int maximumFileSize;
  int ticketMaximumFileUpload;
  DateTime createdDate;

  AppConfigScreenResponseModel({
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

  factory AppConfigScreenResponseModel.fromJson(Map<String, dynamic> json) => AppConfigScreenResponseModel(
    version: json["version"],
    apkUrl: json["apkUrl"],
    locationFrequency: json["locationFrequency"],
    apiFrequency: json["apiFrequency"],
    enableLog: json["enableLog"],
    enableScreenshot: json["enableScreenshot"],
    enableDeveloperMode: json["enableDeveloperMode"],
    maximumFileSize: json["maximumFileSize"],
    ticketMaximumFileUpload: json["ticketMaximumFileUpload"],
    createdDate: DateTime.parse(json["createdDate"]),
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
    "createdDate": createdDate.toIso8601String(),
  };
}
