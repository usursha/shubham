// To parse this JSON data, do
//
//     final searchItemsRequest = searchItemsRequestFromJson(jsonString);

import 'dart:convert';

SearchItemsRequest searchItemsRequestFromJson(String str) => SearchItemsRequest.fromJson(json.decode(str));

String searchItemsRequestToJson(SearchItemsRequest data) => json.encode(data.toJson());

class SearchItemsRequest {
  String? monthYear;
  String? userType;

  SearchItemsRequest({
    this.monthYear,
    this.userType,
  });

  factory SearchItemsRequest.fromJson(Map<String, dynamic> json) => SearchItemsRequest(
    monthYear: json["monthYear"],
    userType: json["userType"],
  );

  Map<String, dynamic> toJson() => {
    "monthYear": monthYear,
    "userType": userType,
  };
}
