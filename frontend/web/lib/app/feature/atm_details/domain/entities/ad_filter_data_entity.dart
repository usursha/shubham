import 'dart:convert';

class ADFilterDataEntity {
  final String atmId;

  ADFilterDataEntity({
    required this.atmId,
  });

  factory ADFilterDataEntity.fromJson(Map<String, dynamic> json) => ADFilterDataEntity(
        atmId: json["atmId"],
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "atmId": atmId,
      };
}
