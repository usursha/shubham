import 'dart:convert';

import 'package:ops360/commons/extensions/date_extensions.dart';

class AtmReportListEntity {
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
  final int pageNo;
  final int pageSize;

  AtmReportListEntity({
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
    required this.pageNo,
    required this.pageSize,
  });

  factory AtmReportListEntity.fromRawJson(String str) => AtmReportListEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AtmReportListEntity.fromJson(Map<String, dynamic> json) => AtmReportListEntity(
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
        pageNo: json["pageNo"],
        pageSize: json["pageSize"],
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
        "pageNo": pageNo,
        "pageSize": pageSize,
      };
}
