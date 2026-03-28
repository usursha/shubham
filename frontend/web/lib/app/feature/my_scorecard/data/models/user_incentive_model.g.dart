// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_incentive_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserIncentive _$UserIncentiveFromJson(Map<String, dynamic> json) =>
    UserIncentive(
      year: const StringConverter().fromJson(json['year']),
      month: const StringConverter().fromJson(json['month']),
      teamRank: const NumConverter().fromJson(json['teamRank']),
      rankDifference: const NumConverter().fromJson(json['rankDifference']),
      allIndiaRank: const NumConverter().fromJson(json['allIndiaRank']),
      target: const NumConverter().fromJson(json['target']),
      achieved: const NumConverter().fromJson(json['achieved']),
      diffAchievedTarget:
          const NumConverter().fromJson(json['diffAchievedTarget']),
      userLoginId: const StringConverter().fromJson(json['userLoginId']),
      incentiveAmount: const NumConverter().fromJson(json['incentiveAmount']),
    );

Map<String, dynamic> _$UserIncentiveToJson(UserIncentive instance) =>
    <String, dynamic>{
      'year': const StringConverter().toJson(instance.year),
      'month': const StringConverter().toJson(instance.month),
      'teamRank': const NumConverter().toJson(instance.teamRank),
      'rankDifference': const NumConverter().toJson(instance.rankDifference),
      'allIndiaRank': const NumConverter().toJson(instance.allIndiaRank),
      'target': const NumConverter().toJson(instance.target),
      'achieved': const NumConverter().toJson(instance.achieved),
      'diffAchievedTarget':
          const NumConverter().toJson(instance.diffAchievedTarget),
      'userLoginId': const StringConverter().toJson(instance.userLoginId),
      'incentiveAmount': const NumConverter().toJson(instance.incentiveAmount),
    };
