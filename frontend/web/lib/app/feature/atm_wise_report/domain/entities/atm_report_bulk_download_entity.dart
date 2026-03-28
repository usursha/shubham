import 'dart:convert';

class AtmReportBulkDownloadEntity {
  final String startDate;
  final String endDate;
  final String format;

  AtmReportBulkDownloadEntity({
    required this.startDate,
    required this.endDate,
    required this.format,
  });

  factory AtmReportBulkDownloadEntity.fromRawJson(String str) => AtmReportBulkDownloadEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AtmReportBulkDownloadEntity.fromJson(Map<String, dynamic> json) => AtmReportBulkDownloadEntity(
        startDate: json["startDate"],
        endDate: json["endDate"],
        format: json["format"],
      );

  Map<String, dynamic> toJson() => {
        "startDate": startDate,
        "endDate": endDate,
        "format": format,
      };
}
