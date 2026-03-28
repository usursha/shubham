// To parse this JSON data, do
//
//     final commentEtaByCmRequestModel = commentEtaByCmRequestModelFromJson(jsonString);

import 'dart:convert';

CommentEtaByCmRequestModel commentEtaByCmRequestModelFromJson(String str) =>
    CommentEtaByCmRequestModel.fromJson(json.decode(str));

String commentEtaByCmRequestModelToJson(CommentEtaByCmRequestModel data) =>
    json.encode(data.toJson());

class CommentEtaByCmRequestModel {
  String ticketNumber;
  String atmid;
  String internalRemark;
  String owner;
  String subcallType;
  String customerRemark;
  String createdBy;
  String lastModifiedBy;
  String etaDateTime;
  EtaDocumentDto etaDocumentDto;

  CommentEtaByCmRequestModel({
    required this.ticketNumber,
    required this.atmid,
    required this.internalRemark,
    required this.owner,
    required this.subcallType,
    required this.customerRemark,
    required this.createdBy,
    required this.lastModifiedBy,
    required this.etaDateTime,
    required this.etaDocumentDto,
  });

  factory CommentEtaByCmRequestModel.fromJson(Map<String, dynamic> json) =>
      CommentEtaByCmRequestModel(
        ticketNumber: json["ticketNumber"],
        atmid: json["atmid"],
        internalRemark: json["internalRemark"],
        owner: json["owner"],
        subcallType: json["subcallType"],
        customerRemark: json["customerRemark"],
        createdBy: json["createdBy"],
        lastModifiedBy: json["lastModifiedBy"],
        etaDateTime: json["etaDateTime"],
        etaDocumentDto: EtaDocumentDto.fromJson(json["etaDocumentDto"]),
      );

  Map<String, dynamic> toJson() => {
        "ticketNumber": ticketNumber,
        "atmid": atmid,
        "internalRemark": internalRemark,
        "owner": owner,
        "subcallType": subcallType,
        "customerRemark": customerRemark,
        "createdBy": createdBy,
        "lastModifiedBy": lastModifiedBy,
        "etaDateTime": etaDateTime,
        "etaDocumentDto": etaDocumentDto.toJson(),
      };
}

class EtaDocumentDto {
  String document;
  String documentName;
  String document1;
  String document1Name;
  String document2;
  String document2Name;
  String document3;
  String document3Name;
  String document4;
  String document4Name;

  EtaDocumentDto({
    required this.document,
    required this.documentName,
    required this.document1,
    required this.document1Name,
    required this.document2,
    required this.document2Name,
    required this.document3,
    required this.document3Name,
    required this.document4,
    required this.document4Name,
  });

  factory EtaDocumentDto.fromJson(Map<String, dynamic> json) => EtaDocumentDto(
        document: json["document"],
        documentName: json["documentName"],
        document1: json["document1"],
        document1Name: json["document1Name"],
        document2: json["document2"],
        document2Name: json["document2Name"],
        document3: json["document3"],
        document3Name: json["document3Name"],
        document4: json["document4"],
        document4Name: json["document4Name"],
      );

  Map<String, dynamic> toJson() => {
        "document": document,
        "documentName": documentName,
        "document1": document1,
        "document1Name": document1Name,
        "document2": document2,
        "document2Name": document2Name,
        "document3": document3,
        "document3Name": document3Name,
        "document4": document4,
        "document4Name": document4Name,
      };
}
