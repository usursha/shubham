import 'package:meta/meta.dart';
import 'dart:convert';

class AdgImageRemarkEntity {
  final String atmId;
  final String ticketNumber;

  AdgImageRemarkEntity({
    required this.atmId,
    required this.ticketNumber,
  });

  factory AdgImageRemarkEntity.fromRawJson(String str) => AdgImageRemarkEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AdgImageRemarkEntity.fromJson(Map<String, dynamic> json) => AdgImageRemarkEntity(
        atmId: json["atmId"],
        ticketNumber: json["ticketNumber"],
      );

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
        "ticketNumber": ticketNumber,
      };
}
