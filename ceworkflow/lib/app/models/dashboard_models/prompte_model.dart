// To parse this JSON data, do
//
//     final updateTicketPrompteResponse = updateTicketPrompteResponseFromJson(jsonString);

import 'dart:convert';

List<UpdateTicketPrompteResponse> updateTicketPrompteResponseFromJson(
        dynamic str) =>
    List<UpdateTicketPrompteResponse>.from(
        str.map((x) => UpdateTicketPrompteResponse.fromJson(x)));

String updateTicketPrompteResponseToJson(
        List<UpdateTicketPrompteResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class UpdateTicketPrompteResponse {
  int? srNo;
  String? promptMsg;

  UpdateTicketPrompteResponse({
    this.srNo,
    this.promptMsg,
  });

  factory UpdateTicketPrompteResponse.fromJson(Map<String, dynamic> json) =>
      UpdateTicketPrompteResponse(
        srNo: json["srNo"],
        promptMsg: json["promptMsg"],
      );

  Map<String, dynamic> toJson() => {
        "srNo": srNo,
        "promptMsg": promptMsg,
      };
}
