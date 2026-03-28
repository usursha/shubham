// To parse this JSON data, do
//
//     final ceWiseReportSearchResponseModel = ceWiseReportSearchResponseModelFromJson(jsonString);

import 'dart:convert';

List<String> ceWiseReportSearchResponseModelFromJson(String str) => List<String>.from(json.decode(str).map((x) => x));

String ceWiseReportSearchResponseModelToJson(List<String> data) => json.encode(List<dynamic>.from(data.map((x) => x)));
