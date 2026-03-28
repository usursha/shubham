import 'package:meta/meta.dart';
import 'dart:convert';

class IoaListEntity {
  final int pageNumber;
  final int pageSize;
  final String sortOption;
  final String bank;
  final String grade;
  final String status;
  final String uptimeStatus;
  final String searchText;

  IoaListEntity({
    required this.pageNumber,
    required this.pageSize,
    this.sortOption = '',
    this.bank = '',
    this.grade = '',
    this.status = '',
    this.uptimeStatus = '',
    this.searchText = '',
  });

  factory IoaListEntity.fromRawJson(String str) =>
      IoaListEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IoaListEntity.fromJson(Map<String, dynamic> json) => IoaListEntity(
        pageNumber: json["pageNumber"],
        pageSize: json["pageSize"],
        sortOption: json["sortOption"],
        bank: json["bank"],
        grade: json["grade"],
        status: json["status"],
        uptimeStatus: json["uptimeStatus"],
        searchText: json["searchText"],
      );

  Map<String, dynamic> toJson() => {
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        if (sortOption.isNotEmpty) "sortOption": sortOption,
        if (bank.isNotEmpty) "bank": bank,
        if (grade.isNotEmpty) "grade": grade,
        if (status.isNotEmpty) "status": status,
        if (uptimeStatus.isNotEmpty) "uptime_status": uptimeStatus,
        if (searchText.isNotEmpty) "searchText": searchText,
      };
}
