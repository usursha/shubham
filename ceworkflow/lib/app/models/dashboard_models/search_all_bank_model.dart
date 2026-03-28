// To parse this JSON data, do
//
//     final searchAllBankResponse = searchAllBankResponseFromJson(jsonString);

import 'dart:convert';

List<SearchAllBankResponse> searchAllBankResponseFromJson(dynamic str) => List<SearchAllBankResponse>.from(str.map((x) => SearchAllBankResponse.fromJson(x)));

String searchAllBankResponseToJson(List<SearchAllBankResponse> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SearchAllBankResponse {
    String? bank;
    String? location;

    SearchAllBankResponse({
        this.bank,
        this.location,
    });

    factory SearchAllBankResponse.fromJson(Map<String, dynamic> json) => SearchAllBankResponse(
        bank: json["bank"],
        location: json["location"],
    );

    Map<String, dynamic> toJson() => {
        "bank": bank,
        "location": location,
    };
}
