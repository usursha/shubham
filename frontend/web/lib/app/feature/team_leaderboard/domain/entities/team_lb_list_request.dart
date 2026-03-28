import 'dart:convert';

class TeamLbListRequest {
  final String username;
  final String paramMonthYear;
  final int sortTypeId;
  final int targetAchievedMin;
  final int targetAchievedMax;

  TeamLbListRequest({
    required this.username,
    required this.paramMonthYear,
    required this.sortTypeId,
    required this.targetAchievedMin,
    required this.targetAchievedMax,
  });

  TeamLbListRequest copyWith({
    String? username,
    String? paramMonthYear,
    int? sortTypeId,
    int? targetAchievedMin,
    int? targetAchievedMax,
  }) =>
      TeamLbListRequest(
        username: username ?? this.username,
        paramMonthYear: paramMonthYear ?? this.paramMonthYear,
        sortTypeId: sortTypeId ?? this.sortTypeId,
        targetAchievedMin: targetAchievedMin ?? this.targetAchievedMin,
        targetAchievedMax: targetAchievedMax ?? this.targetAchievedMax,
      );

  factory TeamLbListRequest.fromRawJson(String str) => TeamLbListRequest.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory TeamLbListRequest.fromJson(Map<String, dynamic> json) => TeamLbListRequest(
        username: json["username"],
        paramMonthYear: json["paramMonthYear"],
        sortTypeId: json["sortTypeId"],
        targetAchievedMin: json["targetAchievedMin"],
        targetAchievedMax: json["targetAchievedMax"],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "paramMonthYear": paramMonthYear,
        "sortTypeId": sortTypeId,
        "targetAchievedMin": targetAchievedMin,
        "targetAchievedMax": targetAchievedMax,
      };
}
