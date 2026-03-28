import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'user_incentive_model.g.dart';

@JsonSerializable(converters: [StringConverter(), NumConverter()])
class UserIncentive {
  @JsonKey(name: "year")
  final String year;
  @JsonKey(name: "month")
  final String month;
  @JsonKey(name: "teamRank")
  final num teamRank;
  @JsonKey(name: "rankDifference")
  final num rankDifference;
  @JsonKey(name: "allIndiaRank")
  final num allIndiaRank;
  @JsonKey(name: "target")
  final num target;
  @JsonKey(name: "achieved")
  final num achieved;
  @JsonKey(name: "diffAchievedTarget")
  final num diffAchievedTarget;
  @JsonKey(name: "userLoginId")
  final String userLoginId;
  @JsonKey(name: "incentiveAmount")
  final num incentiveAmount;

  UserIncentive({
    required this.year,
    required this.month,
    required this.teamRank,
    required this.rankDifference,
    required this.allIndiaRank,
    required this.target,
    required this.achieved,
    required this.diffAchievedTarget,
    required this.userLoginId,
    required this.incentiveAmount,
  });

  UserIncentive copyWith({
    String? year,
    String? month,
    num? teamRank,
    num? rankDifference,
    num? allIndiaRank,
    num? target,
    num? achieved,
    num? diffAchievedTarget,
    String? userLoginId,
    num? incentiveAmount,
  }) =>
      UserIncentive(
        year: year ?? this.year,
        month: month ?? this.month,
        teamRank: teamRank ?? this.teamRank,
        rankDifference: rankDifference ?? this.rankDifference,
        allIndiaRank: allIndiaRank ?? this.allIndiaRank,
        target: target ?? this.target,
        achieved: achieved ?? this.achieved,
        diffAchievedTarget: diffAchievedTarget ?? this.diffAchievedTarget,
        userLoginId: userLoginId ?? this.userLoginId,
        incentiveAmount: incentiveAmount ?? this.incentiveAmount,
      );

  static List<UserIncentive> fromList(List<dynamic> jsonList) {
    final list = <UserIncentive>[];
    for (final elementJson in jsonList) {
      try {
        final obj = UserIncentive.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  factory UserIncentive.fromJson(Map<String, dynamic> json) =>
      _$UserIncentiveFromJson(json);

  Map<String, dynamic> toJson() => _$UserIncentiveToJson(this);
}
