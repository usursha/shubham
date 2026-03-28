import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'total_team_members_model.g.dart';

@JsonSerializable(converters: [StringConverter()])
class TotalTeamMembers {
  @JsonKey(name: "teamCount")
  final String teamCount;
  @JsonKey(name: "totalCount")
  final String totalCount;

  TotalTeamMembers({
    required this.teamCount,
    required this.totalCount,
  });

  TotalTeamMembers copyWith({
    String? teamCount,
    String? totalCount,
  }) =>
      TotalTeamMembers(
        teamCount: teamCount ?? this.teamCount,
        totalCount: totalCount ?? this.totalCount,
      );

  factory TotalTeamMembers.fromJson(Map<String, dynamic> json) =>
      _$TotalTeamMembersFromJson(json);

  Map<String, dynamic> toJson() => _$TotalTeamMembersToJson(this);
}
