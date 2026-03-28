// To parse this JSON data, do
//
//     final updateTicketRemarkCustomer = updateTicketRemarkCustomerFromJson(jsonString);

import 'dart:convert';

List<UpdateTicketRemarkCustomer> updateTicketRemarkCustomerFromJson(dynamic str) => List<UpdateTicketRemarkCustomer>.from(
        str.map((x) => UpdateTicketRemarkCustomer.fromJson(x)));

String updateTicketRemarkCustomerToJson(List<UpdateTicketRemarkCustomer> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));


class UpdateTicketRemarkCustomer {
  String remarks;

  UpdateTicketRemarkCustomer({
    required this.remarks,
  });

  factory UpdateTicketRemarkCustomer.fromJson(Map<String, dynamic> json) => UpdateTicketRemarkCustomer(
    remarks: json["remarks"],
  );

  Map<String, dynamic> toJson() => {
    "remarks": remarks,
  };
}
