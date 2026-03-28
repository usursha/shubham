// To parse this JSON data, do
//
//     final assignedAtmResponse = assignedAtmResponseFromJson(jsonString);

import 'dart:convert';

List<AssignedAtmResponse> assignedAtmResponseFromJson(dynamic str) =>
    List<AssignedAtmResponse>.from(
        str.map((x) => AssignedAtmResponse.fromJson(x)));

String assignedAtmResponseToJson(List<AssignedAtmResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class AssignedAtmResponse {
  String? atmId;
  String? location;
  String? bank;

  AssignedAtmResponse({
    this.atmId,
    this.location,
    this.bank,
  });

  factory AssignedAtmResponse.fromJson(Map<String, dynamic> json) =>
      AssignedAtmResponse(
        atmId: json["atmId"],
        location: json["location"],
        bank: json["bank"],
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "location": location,
        "bank": bank,
      };
}
