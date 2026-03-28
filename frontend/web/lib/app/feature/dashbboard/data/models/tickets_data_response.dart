// To parse this JSON data, do
//
//     final ticketsDataResponse = ticketsDataResponseFromJson(jsonString);

import 'dart:convert';

TicketsDataResponse ticketsDataResponseFromJson(String str) => TicketsDataResponse.fromJson(json.decode(str));

String ticketsDataResponseToJson(TicketsDataResponse data) => json.encode(data.toJson());

class TicketsDataResponse {
  List<TicketData> data;

  TicketsDataResponse({
    required this.data,
  });

  factory TicketsDataResponse.fromJson(Map<String, dynamic> json) => TicketsDataResponse(
    data: List<TicketData>.from(json["data"].map((x) => TicketData.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class TicketData {
  String? title;
  String? value;
  String? color;

  TicketData({
    required this.title,
    required this.value,
    required this.color,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) => TicketData(
    title: json["title"],
    value: json["value"],
    color: json["color"],
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "value": value,
    "color": color,
  };
}
