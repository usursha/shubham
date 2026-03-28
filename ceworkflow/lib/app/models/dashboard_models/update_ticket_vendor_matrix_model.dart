// To parse this JSON data, do
//
//     final updateTicketVendorMatrix = updateTicketVendorMatrixFromJson(jsonString);

import 'dart:convert';

UpdateTicketVendorMatrix updateTicketVendorMatrixFromJson(dynamic str) =>
    UpdateTicketVendorMatrix.fromJson(str);

String updateTicketVendorMatrixToJson(UpdateTicketVendorMatrix data) =>
    json.encode(data.toJson());

class UpdateTicketVendorMatrix {
  String? location;
  List<Datum>? data;

  UpdateTicketVendorMatrix({
    this.location,
    this.data,
  });

  factory UpdateTicketVendorMatrix.fromJson(Map<String, dynamic> json) =>
      UpdateTicketVendorMatrix(
        location: json["location"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "location": location,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? level;
  List<Contact>? contacts;

  Datum({
    this.level,
    this.contacts,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        level: json["level"],
        contacts: json["contacts"] == null
            ? []
            : List<Contact>.from(
                json["contacts"]!.map((x) => Contact.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "level": level,
        "contacts": contacts == null
            ? []
            : List<dynamic>.from(contacts!.map((x) => x.toJson())),
      };
}

class Contact {
  int? id;
  String? contactPerson;
  String? category;
  String? email;
  String? phoneNumber;

  Contact({
    this.id,
    this.contactPerson,
    this.category,
    this.email,
    this.phoneNumber,
  });

  factory Contact.fromJson(Map<String, dynamic> json) => Contact(
        id: json["id"],
        contactPerson: json["contactPerson"],
        category: json["category"],
        email: json["email"],
        phoneNumber: json["phoneNumber"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "contactPerson": contactPerson,
        "category": category,
        "email": email,
        "phoneNumber": phoneNumber,
      };
}
