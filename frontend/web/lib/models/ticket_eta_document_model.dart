// To parse this JSON data, do
//
//     final ticketEtaDocumentModel = ticketEtaDocumentModelFromJson(jsonString);

import 'dart:convert';

List<TicketEtaDocumentModel> ticketEtaDocumentModelFromJson(String str) =>
    List<TicketEtaDocumentModel>.from(
        json.decode(str).map((x) => TicketEtaDocumentModel.fromJson(x)));

String ticketEtaDocumentModelToJson(List<TicketEtaDocumentModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TicketEtaDocumentModel {
  String document;
  String name;

  TicketEtaDocumentModel({
    required this.document,
    required this.name,
  });

  factory TicketEtaDocumentModel.fromJson(Map<String, dynamic> json) =>
      TicketEtaDocumentModel(
        document: json["document"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "document": document,
        "name": name,
      };
}
