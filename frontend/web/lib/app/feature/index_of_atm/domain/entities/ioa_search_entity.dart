import 'dart:convert';

class IoaSearchEntity {
  final String bank;
  final String grade;
  final String status;
  final String uptimeStatus;

  IoaSearchEntity({
    this.bank = '',
    this.grade = '',
    this.status = '',
    this.uptimeStatus = '',
  });

  factory IoaSearchEntity.fromRawJson(String str) => IoaSearchEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IoaSearchEntity.fromJson(Map<String, dynamic> json) => IoaSearchEntity(
        bank: json["bank"],
        grade: json["grade"],
        status: json["status"],
        uptimeStatus: json["uptime_status"],
      );

  Map<String, dynamic> toJson() => {
        if (bank.isNotEmpty) "bank": bank,
        if (grade.isNotEmpty) "grade": grade,
        if (status.isNotEmpty) "status": status,
        if (uptimeStatus.isNotEmpty) "uptime_status": uptimeStatus,
      };
}
