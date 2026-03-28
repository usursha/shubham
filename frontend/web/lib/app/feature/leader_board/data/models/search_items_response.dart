// To parse this JSON data, do
//
//     final searchItemsResponse = searchItemsResponseFromJson(jsonString);

import 'dart:convert';

List<SearchItemsResponse> searchItemsResponseFromJson(String str) => List<SearchItemsResponse>.from(json.decode(str).map((x) => SearchItemsResponse.fromJson(x)));

String searchItemsResponseToJson(List<SearchItemsResponse> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SearchItemsResponse {
  String? fullName;

  SearchItemsResponse({
    this.fullName,
  });

  factory SearchItemsResponse.fromJson(Map<String, dynamic> json) => SearchItemsResponse(
    fullName: json["fullName"],
  );

  Map<String, dynamic> toJson() => {
    "fullName": fullName,
  };
}
