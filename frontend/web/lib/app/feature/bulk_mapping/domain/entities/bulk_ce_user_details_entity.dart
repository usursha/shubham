import 'package:meta/meta.dart';
import 'dart:convert';

class BulkCeUserDetailsEntity {
  final String excludeCeUsername;

  BulkCeUserDetailsEntity({
    required this.excludeCeUsername,
  });

  factory BulkCeUserDetailsEntity.fromRawJson(String str) => BulkCeUserDetailsEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory BulkCeUserDetailsEntity.fromJson(Map<String, dynamic> json) => BulkCeUserDetailsEntity(
        excludeCeUsername: json["excludeCEUsername"],
      );

  Map<String, dynamic> toJson() => {
        "excludeCEUsername": excludeCeUsername,
      };
}
