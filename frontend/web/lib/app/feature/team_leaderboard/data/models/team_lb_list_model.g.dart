// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_lb_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamLBList _$TeamLBListFromJson(Map<String, dynamic> json) => TeamLBList(
      rank: const NumConverter().fromJson(json['rank']),
      userDisplayName:
          const StringConverter().fromJson(json['userDisplayName']),
      username: const StringConverter().fromJson(json['username']),
      diffPreviousRank: const NumConverter().fromJson(json['diffPreviousRank']),
      allIndiaRank: const NumConverter().fromJson(json['allIndiaRank']),
      achieved: const NumConverter().fromJson(json['achieved']),
      target: const NumConverter().fromJson(json['target']),
      diffAchievedTarget:
          const NumConverter().fromJson(json['diffAchievedTarget']),
      incentive: const StringConverter().fromJson(json['incentive']),
      consistencyBonus:
          const StringConverter().fromJson(json['consistencyBonus']),
      reward: const StringConverter().fromJson(json['reward']),
      location: const StringConverter().fromJson(json['location']),
      cmFullname: const StringConverter().fromJson(json['cmFullname']),
      scmFullname: const StringConverter().fromJson(json['scmFullname']),
      rcmFullname: const StringConverter().fromJson(json['rcmFullname']),
      nationalHead: const StringConverter().fromJson(json['nationalHead']),
      profilePic: const StringConverter().fromJson(json['profilePic']),
    );

Map<String, dynamic> _$TeamLBListToJson(TeamLBList instance) =>
    <String, dynamic>{
      'rank': const NumConverter().toJson(instance.rank),
      'userDisplayName':
          const StringConverter().toJson(instance.userDisplayName),
      'username': const StringConverter().toJson(instance.username),
      'diffPreviousRank':
          const NumConverter().toJson(instance.diffPreviousRank),
      'allIndiaRank': const NumConverter().toJson(instance.allIndiaRank),
      'achieved': const NumConverter().toJson(instance.achieved),
      'target': const NumConverter().toJson(instance.target),
      'diffAchievedTarget':
          const NumConverter().toJson(instance.diffAchievedTarget),
      'incentive': const StringConverter().toJson(instance.incentive),
      'consistencyBonus':
          const StringConverter().toJson(instance.consistencyBonus),
      'reward': const StringConverter().toJson(instance.reward),
      'location': const StringConverter().toJson(instance.location),
      'cmFullname': const StringConverter().toJson(instance.cmFullname),
      'scmFullname': const StringConverter().toJson(instance.scmFullname),
      'rcmFullname': const StringConverter().toJson(instance.rcmFullname),
      'nationalHead': const StringConverter().toJson(instance.nationalHead),
      'profilePic': const StringConverter().toJson(instance.profilePic),
    };
