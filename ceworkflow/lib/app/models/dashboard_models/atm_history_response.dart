// To parse this JSON data, do
//
//     final ticketHistoryResponse = ticketHistoryResponseFromJson(jsonString);

import 'dart:convert';

List<TicketHistoryResponse> ticketHistoryResponseFromJson(dynamic str) => List<TicketHistoryResponse>.from(str.map((x) => TicketHistoryResponse.fromJson(x)));

String ticketHistoryResponseToJson(List<TicketHistoryResponse> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TicketHistoryResponse {
    String? atmId;
    String? ticketNumber;
    String? owner;
    String? subcall;
    String? issue;
    String? calldate;
    String? downTime;

    TicketHistoryResponse({
        this.atmId,
        this.ticketNumber,
        this.owner,
        this.subcall,
        this.issue,
        this.calldate,
        this.downTime,
    });

    factory TicketHistoryResponse.fromJson(Map<String, dynamic> json) => TicketHistoryResponse(
        atmId: json["atmId"] ?? "",
        ticketNumber: json["ticketNumber"] ?? "",
        owner: json["owner"] ?? "",
        subcall: json["subcall"] ?? "",
        issue: json["issue"] ?? "",
        calldate: json["calldate"] ?? "",
        downTime: json["downTime"] ?? "",
    );

    Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "ticketNumber": ticketNumber,
        "owner": owner,
        "subcall": subcall,
        "issue": issue,
        "calldate": calldate,
        "downTime": downTime,
    };
}
