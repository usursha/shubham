// To parse this JSON data, do
//
//     final ticketScreenLtResponse = ticketScreenLtResponseFromJson(jsonString);

import 'dart:convert';

TicketScreenLtResponse ticketScreenLtResponseFromJson(dynamic str) =>
    TicketScreenLtResponse.fromJson(str);

String ticketScreenLtResponseToJson(TicketScreenLtResponse data) =>
    json.encode(data.toJson());

class TicketScreenLtResponse {
  String? ticketPhoto;
  String? ticketComment;
  String? ticketReset;
  String? ticketUpload;
  String? ticketSelectReason;
  String? ticketReason;
  String? ticketEnterRemarkHere;
  String? ticketAtmId;
  String? ticketRequestedBy;
  String? ticketUploadedDocuments;
  String? ticketCreateNewTask;
  String? ticketSubmit;
  String? ticketAttachDocumentOptional;

  TicketScreenLtResponse({
    this.ticketPhoto,
    this.ticketComment,
    this.ticketReset,
    this.ticketUpload,
    this.ticketSelectReason,
    this.ticketReason,
    this.ticketEnterRemarkHere,
    this.ticketAtmId,
    this.ticketRequestedBy,
    this.ticketUploadedDocuments,
    this.ticketCreateNewTask,
    this.ticketSubmit,
    this.ticketAttachDocumentOptional,
  });

  factory TicketScreenLtResponse.fromJson(Map<String, dynamic> json) =>
      TicketScreenLtResponse(
        ticketPhoto: json["ticket.photo"],
        ticketComment: json["ticket.comment"],
        ticketReset: json["ticket.reset"],
        ticketUpload: json["ticket.upload"],
        ticketSelectReason: json["ticket.select-reason"],
        ticketReason: json["ticket.reason"],
        ticketEnterRemarkHere: json["ticket.enter-remark-here"],
        ticketAtmId: json["ticket.atm-id"],
        ticketRequestedBy: json["ticket.requested-by"],
        ticketUploadedDocuments: json["ticket.uploaded-documents"],
        ticketCreateNewTask: json["ticket.create-new-task"],
        ticketSubmit: json["ticket.submit"],
        ticketAttachDocumentOptional: json["ticket.attach-document-optional"],
      );

  Map<String, dynamic> toJson() => {
        "ticket.photo": ticketPhoto,
        "ticket.comment": ticketComment,
        "ticket.reset": ticketReset,
        "ticket.upload": ticketUpload,
        "ticket.select-reason": ticketSelectReason,
        "ticket.reason": ticketReason,
        "ticket.enter-remark-here": ticketEnterRemarkHere,
        "ticket.atm-id": ticketAtmId,
        "ticket.requested-by": ticketRequestedBy,
        "ticket.uploaded-documents": ticketUploadedDocuments,
        "ticket.create-new-task": ticketCreateNewTask,
        "ticket.submit": ticketSubmit,
        "ticket.attach-document-optional": ticketAttachDocumentOptional,
      };
}
