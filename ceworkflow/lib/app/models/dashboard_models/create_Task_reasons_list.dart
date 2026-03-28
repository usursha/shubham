// To parse this JSON data, do
//
//     final createTaskReasonsListResponse = createTaskReasonsListResponseFromJson(jsonString);

import 'dart:convert';

List<CreateTaskReasonsListResponse> createTaskReasonsListResponseFromJson(
        dynamic str) =>
    List<CreateTaskReasonsListResponse>.from(
        str.map((x) => CreateTaskReasonsListResponse.fromJson(x)));

String createTaskReasonsListResponseToJson(
        List<CreateTaskReasonsListResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CreateTaskReasonsListResponse {
  String? reason;

  CreateTaskReasonsListResponse({
    this.reason,
  });

  factory CreateTaskReasonsListResponse.fromJson(Map<String, dynamic> json) =>
      CreateTaskReasonsListResponse(
        reason: json["reason"],
      );

  Map<String, dynamic> toJson() => {
        "reason": reason,
      };
}
