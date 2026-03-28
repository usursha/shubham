import 'dart:convert';

class IOATargetMtdEntity {
  final String userType;
  final String userId;
  final String date;

  IOATargetMtdEntity({
    required this.userType,
    required this.userId,
    required this.date,
  });

  factory IOATargetMtdEntity.fromRawJson(String str) =>
      IOATargetMtdEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory IOATargetMtdEntity.fromJson(Map<String, dynamic> json) =>
      IOATargetMtdEntity(
        userType: json["userType"],
        userId: json["userId"],
        date: json["date"],
      );

  Map<String, dynamic> toJson() => {
        "userType": userType,
        "userId": userId,
        "date": date,
      };
}
