// To parse this JSON data, do
//
//     final indexOfTicketSearchSuggestionResponseModel = indexOfTicketSearchSuggestionResponseModelFromJson(jsonString);

import 'dart:convert';

List<String> indexOfTicketSearchSuggestionResponseModelFromJson(String str) =>
    List<String>.from(json.decode(str).map((x) => x));

String indexOfTicketSearchSuggestionResponseModelToJson(List<String> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x)));
