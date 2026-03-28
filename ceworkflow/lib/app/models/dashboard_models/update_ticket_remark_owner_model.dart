// To parse this JSON data, do
//
//     final updateTicketRemarkOwner = updateTicketRemarkOwnerFromJson(jsonString);

import 'dart:convert';

List<UpdateTicketRemarkOwner> updateTicketRemarkOwnerFromJson(dynamic str) =>
    List<UpdateTicketRemarkOwner>.from(str.map((x) => UpdateTicketRemarkOwner.fromJson(x)));

String updateTicketRemarkOwnerToJson(List<UpdateTicketRemarkOwner> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UpdateTicketRemarkOwner {
  dynamic id;
  String? name;
  String? etaEnable;
  String? updateEnable;

  UpdateTicketRemarkOwner({
    this.id,
    this.name,
    this.etaEnable,
    this.updateEnable,
  });

  factory UpdateTicketRemarkOwner.fromJson(Map<String, dynamic> json) =>
      UpdateTicketRemarkOwner(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        etaEnable: json["etaEnable"] ?? "true",
        updateEnable: json["updateEnable"] ?? "true",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "etaEnable": etaEnable,
        "updateEnable": updateEnable,
      };
}
