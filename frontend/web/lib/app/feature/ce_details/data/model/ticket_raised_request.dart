

import 'dart:convert';

TicketRaisedRequest ticketRaisedRequestFromJson(String str) => TicketRaisedRequest.fromJson(json.decode(str));

String ticketRaisedRequestToJson(TicketRaisedRequest data) => json.encode(data.toJson());

class TicketRaisedRequest {
  String cmUserId;

  TicketRaisedRequest({
    required this.cmUserId,
  });

  factory TicketRaisedRequest.fromJson(Map<String, dynamic> json) => TicketRaisedRequest(
    cmUserId: json["cmUserId"],
  );

  Map<String, dynamic> toJson() => {
    "cmUserId": cmUserId,
  };
}
