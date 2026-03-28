import 'dart:convert';

import 'package:ops360/commons/extensions/string_extensions.dart';

class AdgImageDetailsEntity {
  final String atmId;
  final String status;
  final String ticketType;
  final String dateStr;
  final String startDate;
  final String endDate;
  final String ticketNumber;
  final String lastModifiedDateStr;

  AdgImageDetailsEntity({
    required this.atmId,
    required this.status,
    required this.ticketType,
    this.dateStr = '',
    this.startDate = '',
    this.endDate = '',
    this.ticketNumber = '',
    this.lastModifiedDateStr = '',
  });

  factory AdgImageDetailsEntity.fromRawJson(String str) => AdgImageDetailsEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AdgImageDetailsEntity.fromJson(Map<String, dynamic> json) => AdgImageDetailsEntity(
        atmId: json["atm_id"],
        status: json["status"],
        ticketType: json["ticketType"],
        dateStr: json["dateStr"],
        startDate: json["startDate"],
        endDate: json["endDate"],
        ticketNumber: json["ticketNumber"],
        lastModifiedDateStr: json["lastModifiedDateStr"],
      );

  Map<String, dynamic> toJson() => {
        "atm_id": atmId,
        "status": status,
        "ticketType": ticketType,
        "dateStr": dateStr,
        "startDate": startDate,
        "endDate": endDate,
        if (ticketNumber.isNotEmpty) "ticketNumber": ticketNumber,
        if (lastModifiedDateStr.isNotEmpty) "lastModifiedDateStr": lastModifiedDateStr,
      };
}
