// To parse this JSON data, do
//
//     final updateTicketDownCall = updateTicketDownCallFromJson(jsonString);

import 'dart:convert';
import 'dart:ffi';

UpdateTicketDownCall updateTicketDownCallFromJson(dynamic str) =>
    UpdateTicketDownCall.fromJson(str);

String updateTicketDownCallToJson(UpdateTicketDownCall data) =>
    json.encode(data.toJson());

class UpdateTicketDownCall {
  String? ticketNumber;
  String? problem;
  String? startTime;
  String? endTime;
  int? expectedTat;
  String? createdDateTime;
  String? atmNo;
  String? address;
  double? mtdUptime;
  String? cra;
  List<VendorDetail>? vendorDetails;

  UpdateTicketDownCall({
    this.ticketNumber,
    this.problem,
    this.startTime,
    this.endTime,
    this.expectedTat,
    this.atmNo,
    this.createdDateTime,
    this.address,
    this.mtdUptime,
    this.cra,
    this.vendorDetails,
  });

  factory UpdateTicketDownCall.fromJson(Map<String, dynamic> json) =>
      UpdateTicketDownCall(
        ticketNumber: json["ticketNumber"] ?? "N/A",
        problem: json["problem"] ?? "N/A",
        startTime: json["startTime"] ?? "N/A",
        endTime: json["endTime"] ?? "N/A",
        expectedTat: json["expectedTat"] ?? "N/A",
        atmNo: json["atmNo"] ?? "N/A",
        address: json["address"] ?? "N/A",
        createdDateTime: json["createDateTime"] ?? "N/A",
        mtdUptime: json["mtdUptime"] ?? "N/A",
        cra: json["cra"] ?? "N/A",
        vendorDetails: json["vendorDetails"] == null
            ? []
            : List<VendorDetail>.from(
                json["vendorDetails"]!.map((x) => VendorDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "ticketNumber": ticketNumber,
        "startTime": startTime,
        "endTime": endTime,
        "expectedTat": expectedTat,
        "atmNo": atmNo,
        "address": address,
        "createDateTime": createdDateTime,
        "mtdUptime": mtdUptime,
        "cra": cra,
        "vendorDetails": vendorDetails == null
            ? []
            : List<dynamic>.from(vendorDetails!.map((x) => x.toJson())),
      };
}

class VendorDetail {
  String? type;
  String? name;

  VendorDetail({
    this.type,
    this.name,
  });

  factory VendorDetail.fromJson(Map<String, dynamic> json) => VendorDetail(
        type: json["type"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "name": name,
      };
}
