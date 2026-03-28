import 'dart:convert';

import 'package:equatable/equatable.dart';

class ScoreCardListEntity extends Equatable {
  final int yearId;
  final int minAchieved;
  final int maxAchieved;
  final int sortId;

  const ScoreCardListEntity({
    required this.yearId,
    required this.minAchieved,
    required this.maxAchieved,
    required this.sortId,
  });
  @override
  List<Object?> get props => [yearId, minAchieved, maxAchieved, sortId];

  ScoreCardListEntity copyWith({
    int? yearId,
    int? minAchieved,
    int? maxAchieved,
    int? sortId,
  }) =>
      ScoreCardListEntity(
        yearId: yearId ?? this.yearId,
        minAchieved: minAchieved ?? this.minAchieved,
        maxAchieved: maxAchieved ?? this.maxAchieved,
        sortId: sortId ?? this.sortId,
      );

  factory ScoreCardListEntity.fromRawJson(String str) =>
      ScoreCardListEntity.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ScoreCardListEntity.fromJson(Map<String, dynamic> json) =>
      ScoreCardListEntity(
        yearId: json["yearId"],
        minAchieved: json["minAchieved"],
        maxAchieved: json["maxAchieved"],
        sortId: json["sortId"],
      );

  Map<String, dynamic> toJson() => {
        "yearId": yearId,
        "minAchieved": minAchieved,
        "maxAchieved": maxAchieved,
        "sortId": sortId,
      };
}
