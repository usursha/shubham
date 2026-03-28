import 'package:meta/meta.dart';
import 'dart:convert';

import 'package:ops360/commons/extensions/date_extensions.dart';

class AtmReportFilterEntity {
  final DateTime startDate;
  final DateTime endDate;
  final String? uptimeRange;
  final DateTime? liveDate;
  final String? atmId;
  final String? bankName;
  final String? city;
  final String? site;
  final String? siteId;
  final String? status;

  AtmReportFilterEntity({
    required this.startDate,
    required this.endDate,
    this.uptimeRange,
    this.liveDate,
    this.atmId,
    this.bankName,
    this.city,
    this.site,
    this.siteId,
    this.status,
  });

  factory AtmReportFilterEntity.fromRawJson(String str) => AtmReportFilterEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AtmReportFilterEntity.fromJson(Map<String, dynamic> json) => AtmReportFilterEntity(
        startDate: json["startDate"],
        endDate: json["endDate"],
        uptimeRange: json["uptimeRange"],
        liveDate: json["liveDate"],
        atmId: json["atmId"],
        bankName: json["bankName"],
        city: json["city"],
        site: json["site"],
        siteId: json["siteId"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "startDate": startDate.ddMMMyyyy,
        "endDate": endDate.ddMMMyyyy,
        "uptimeRange": uptimeRange ?? '',
        "liveDate": liveDate.ddMMMyyyy,
        "atmId": atmId ?? '',
        "bankName": bankName ?? '',
        "city": city ?? '',
        "site": site ?? '',
        "siteId": siteId ?? '',
        "status": status ?? '',
      };
}
