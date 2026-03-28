import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';
part 'team_lb_list_model.g.dart';

@JsonSerializable(converters: [StringConverter(), NumConverter()])
class TeamLBList {
  @JsonKey(name: "rank")
  final num rank;
  @JsonKey(name: "userDisplayName")
  final String userDisplayName;
  @JsonKey(name: "username")
  final String username;
  @JsonKey(name: "diffPreviousRank")
  final num diffPreviousRank;
  @JsonKey(name: "allIndiaRank")
  final num allIndiaRank;
  @JsonKey(name: "achieved")
  final num achieved;
  @JsonKey(name: "target")
  final num target;
  @JsonKey(name: "diffAchievedTarget")
  final num diffAchievedTarget;
  @JsonKey(name: "incentive")
  final String incentive;
  @JsonKey(name: "consistencyBonus")
  final String consistencyBonus;
  @JsonKey(name: "reward")
  final String reward;
  @JsonKey(name: "location")
  final String location;
  @JsonKey(name: "cmFullname")
  final String cmFullname;
  @JsonKey(name: "scmFullname")
  final String scmFullname;
  @JsonKey(name: "rcmFullname")
  final String rcmFullname;
  @JsonKey(name: "nationalHead")
  final String nationalHead;
  @JsonKey(name: "profilePic")
  final String profilePic;

  TeamLBList({
    required this.rank,
    required this.userDisplayName,
    required this.username,
    required this.diffPreviousRank,
    required this.allIndiaRank,
    required this.achieved,
    required this.target,
    required this.diffAchievedTarget,
    required this.incentive,
    required this.consistencyBonus,
    required this.reward,
    required this.location,
    required this.cmFullname,
    required this.scmFullname,
    required this.rcmFullname,
    required this.nationalHead,
    required this.profilePic,
  });

  static List<TeamLBList> fromList(List<dynamic> jsonList) {
    final list = <TeamLBList>[];
    for (final elementJson in jsonList) {
      try {
        final obj = TeamLBList.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  TeamLBList copyWith({
    num? rank,
    String? userDisplayName,
    String? username,
    num? diffPreviousRank,
    num? allIndiaRank,
    num? achieved,
    num? target,
    num? diffAchievedTarget,
    String? incentive,
    String? consistencyBonus,
    String? reward,
    String? location,
    String? cmFullname,
    String? scmFullname,
    String? rcmFullname,
    String? nationalHead,
    String? profilePic,
  }) =>
      TeamLBList(
        rank: rank ?? this.rank,
        userDisplayName: userDisplayName ?? this.userDisplayName,
        username: username ?? this.username,
        diffPreviousRank: diffPreviousRank ?? this.diffPreviousRank,
        allIndiaRank: allIndiaRank ?? this.allIndiaRank,
        achieved: achieved ?? this.achieved,
        target: target ?? this.target,
        diffAchievedTarget: diffAchievedTarget ?? this.diffAchievedTarget,
        incentive: incentive ?? this.incentive,
        consistencyBonus: consistencyBonus ?? this.consistencyBonus,
        reward: reward ?? this.reward,
        location: location ?? this.location,
        cmFullname: cmFullname ?? this.cmFullname,
        scmFullname: scmFullname ?? this.scmFullname,
        rcmFullname: rcmFullname ?? this.rcmFullname,
        nationalHead: nationalHead ?? this.nationalHead,
        profilePic: profilePic ?? this.profilePic,
      );

  factory TeamLBList.fromJson(Map<String, dynamic> json) => _$TeamLBListFromJson(json);

  Map<String, dynamic> toJson() => _$TeamLBListToJson(this);
}
