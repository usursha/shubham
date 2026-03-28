// To parse this JSON data, do
//
//     final ticketDetailsGalleryResponseModel = ticketDetailsGalleryResponseModelFromJson(jsonString);

import 'dart:convert';

TicketDetailsGalleryResponseModel ticketDetailsGalleryResponseModelFromJson(
        String str) =>
    TicketDetailsGalleryResponseModel.fromJson(json.decode(str));

String ticketDetailsGalleryResponseModelToJson(
        TicketDetailsGalleryResponseModel data) =>
    json.encode(data.toJson());

class TicketDetailsGalleryResponseModel {
  List<DocumentData> documentList;

  TicketDetailsGalleryResponseModel({
    required this.documentList,
  });

  factory TicketDetailsGalleryResponseModel.fromJson(
          Map<String, dynamic> json) =>
      TicketDetailsGalleryResponseModel(
        documentList: List<DocumentData>.from(
            json["documentList"].map((x) => DocumentData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "documentList": List<dynamic>.from(documentList.map((x) => x.toJson())),
      };
}

class DocumentData {
  String document;
  String documentName;

  DocumentData({
    required this.document,
    required this.documentName,
  });

  factory DocumentData.fromJson(Map<String, dynamic> json) => DocumentData(
        document: json["document"],
        documentName: json["documentName"],
      );

  Map<String, dynamic> toJson() => {
        "document": document,
        "documentName": documentName,
      };
}
