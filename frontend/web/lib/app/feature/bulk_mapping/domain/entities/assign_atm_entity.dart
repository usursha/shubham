import 'dart:convert';

class AssignedAtmEntity {
  final int leaveId;
  final String mappedType;
  final List<Mapping> mappings;

  AssignedAtmEntity({
    required this.leaveId,
    required this.mappedType,
    required this.mappings,
  });

  factory AssignedAtmEntity.fromRawJson(String str) => AssignedAtmEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AssignedAtmEntity.fromJson(Map<String, dynamic> json) => AssignedAtmEntity(
        leaveId: json["leaveId"],
        mappedType: json["mappedType"],
        mappings: List<Mapping>.from(json["mappings"].map((x) => Mapping.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "leaveId": leaveId,
        "mappedType": mappedType,
        "mappings": List<dynamic>.from(mappings.map((x) => x.toJson())),
      };
}

class Mapping {
  final int ceId;
  final int tempMappedCeId;
  final List<String> atmList;

  Mapping({
    required this.ceId,
    required this.tempMappedCeId,
    required this.atmList,
  });

  factory Mapping.fromRawJson(String str) => Mapping.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Mapping.fromJson(Map<String, dynamic> json) => Mapping(
        ceId: json["ceId"],
        tempMappedCeId: json["tempMappedCeId"],
        atmList: json["atmList"],
      );

  Map<String, dynamic> toJson() => {
        "ceId": ceId,
        "tempMappedCeId": tempMappedCeId,
        "atmList": atmList.join(','),
      };
}
