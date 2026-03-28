// To parse this JSON data, do
//
//     final createTaskAtmidListResponse = createTaskAtmidListResponseFromJson(jsonString);

import 'dart:convert';

List<CreateTaskAtmidListResponse> createTaskAtmidListResponseFromJson(
        dynamic str) =>
    List<CreateTaskAtmidListResponse>.from(
        str.map((x) => CreateTaskAtmidListResponse.fromJson(x)));

String createTaskAtmidListResponseToJson(
        List<CreateTaskAtmidListResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CreateTaskAtmidListResponse {
  String? atmId;

  CreateTaskAtmidListResponse({
    this.atmId,
  });

  factory CreateTaskAtmidListResponse.fromJson(Map<String, dynamic> json) =>
      CreateTaskAtmidListResponse(
        atmId: json["atmid"],
      );

  Map<String, dynamic> toJson() => {
        "atmid": atmId,
      };
}
