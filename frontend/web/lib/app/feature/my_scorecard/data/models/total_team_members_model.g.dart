// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'total_team_members_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TotalTeamMembers _$TotalTeamMembersFromJson(Map<String, dynamic> json) =>
    TotalTeamMembers(
      teamCount: const StringConverter().fromJson(json['teamCount']),
      totalCount: const StringConverter().fromJson(json['totalCount']),
    );

Map<String, dynamic> _$TotalTeamMembersToJson(TotalTeamMembers instance) =>
    <String, dynamic>{
      'teamCount': const StringConverter().toJson(instance.teamCount),
      'totalCount': const StringConverter().toJson(instance.totalCount),
    };
