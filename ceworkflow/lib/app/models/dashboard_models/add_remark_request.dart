// To parse this JSON data, do
//
//     final addRemarkRequest = addRemarkRequestFromJson(jsonString);

import 'dart:convert';

AddRemarkRequest addRemarkRequestFromJson(dynamic str) =>
    AddRemarkRequest.fromJson(str);

String addRemarkRequestToJson(AddRemarkRequest data) =>
    json.encode(data.toJson());

class AddRemarkRequest {
  String? ticketNumber;
  String? atmid;
  String? owner;
  String? customerRemark;
  String? internalRemark;
  String? etaDateTime;
  EtaDocumentDto? etaDocumentDto;
  String? createdBy;
  String? lastModifiedBy;

  AddRemarkRequest({
    this.ticketNumber,
    this.atmid,
    this.owner,
    this.customerRemark,
    this.internalRemark,
    this.etaDateTime,
    this.etaDocumentDto,
    this.createdBy,
    this.lastModifiedBy,
  });

  factory AddRemarkRequest.fromJson(Map<String, dynamic> json) =>
      AddRemarkRequest(
        ticketNumber: json["ticketNumber"],
        atmid: json["atmid"],
        owner: json["owner"],
        customerRemark: json["customerRemark"],
        internalRemark: json["internalRemark"],
        etaDateTime: json["etaDateTime"],
        etaDocumentDto: json["etaDocumentDto"] == null
            ? null
            : EtaDocumentDto.fromJson(json["etaDocumentDto"]),
        createdBy: json["createdBy"],
        lastModifiedBy: json["lastModifiedBy"],
      );

  Map<String, dynamic> toJson() => {
        "ticketNumber": ticketNumber,
        "atmid": atmid,
        "owner": owner,
        "customerRemark": customerRemark,
        "internalRemark": internalRemark,
        "etaDateTime": etaDateTime,
        "etaDocumentDto": etaDocumentDto?.toJson(),
        "createdBy": createdBy,
        "lastModifiedBy": lastModifiedBy,
      };
}

class EtaDocumentDto {
  String? document;
  String? documentName;
  String? document1;
  String? document1Name;
  String? document2;
  String? document2Name;
  String? document3;
  String? document3Name;
  String? document4;
  String? document4Name;

  EtaDocumentDto({
    this.document,
    this.documentName,
    this.document1,
    this.document1Name,
    this.document2,
    this.document2Name,
    this.document3,
    this.document3Name,
    this.document4,
    this.document4Name,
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
