import 'package:meta/meta.dart';
import 'dart:convert';

class UnMappedAtmDistanceEntity {
  final String ceUsername;
  final String newMappedCe;
  final List<String> atmCodeList;

  UnMappedAtmDistanceEntity({
    required this.ceUsername,
    required this.newMappedCe,
    required this.atmCodeList,
  });

  factory UnMappedAtmDistanceEntity.fromRawJson(String str) => UnMappedAtmDistanceEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UnMappedAtmDistanceEntity.fromJson(Map<String, dynamic> json) => UnMappedAtmDistanceEntity(
        ceUsername: json["ceUsername"],
        newMappedCe: json["newMappedCE"],
        atmCodeList: json["atmCodeList"],
      );

  Map<String, dynamic> toJson() => {
        "ceUsername": ceUsername,
        "newMappedCE": newMappedCe,
        "atmCodeList": atmCodeList.join(','),
      };
}
