import 'dart:convert';

import 'package:ops360/commons/extensions/date_extensions.dart';

class AtmReportSearchEntity {
  final DateTime startDate;
  final DateTime endDate;
  final String? searchkey;
  final String? uptimeRange;
  final DateTime? liveDate;
  final String? atmId;
  final String? bankName;
  final String? city;
  final String? site;
  final String? siteId;
  final String? status;
  final String? sortBy;

  AtmReportSearchEntity({
    required this.startDate,
    required this.endDate,
    this.searchkey,
    this.uptimeRange,
    this.liveDate,
    this.atmId,
    this.bankName,
    this.city,
    this.site,
    this.siteId,
    this.status,
    this.sortBy,
  });

  factory AtmReportSearchEntity.fromRawJson(String str) => AtmReportSearchEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AtmReportSearchEntity.fromJson(Map<String, dynamic> json) => AtmReportSearchEntity(
        startDate: json["startDate"],
        endDate: json["endDate"],
        searchkey: json["searchkey"],
        uptimeRange: json["uptimeRange"],
        liveDate: json["liveDate"],
        atmId: json["atmId"],
        bankName: json["bankName"],
        city: json["city"],
        site: json["site"],
        siteId: json["siteId"],
        status: json["status"],
        sortBy: json["sortBy"],
      );

  Map<String, dynamic> toJson() => {
        "startDate": startDate.ddMMMyyyy,
        "endDate": endDate.ddMMMyyyy,
        "searchkey": searchkey ?? '',
        "uptimeRange": uptimeRange ?? '',
        "liveDate": liveDate.ddMMMyyyy,
        "atmId": atmId ?? '',
        "bankName": bankName ?? '',
        "city": city ?? '',
        "site": site ?? '',
        "siteId": siteId ?? '',
        "status": status ?? '',
        "sortBy": sortBy ?? '',
      };
}
