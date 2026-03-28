// To parse this JSON data, do
//
//     final leaderBoardRequest = leaderBoardRequestFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'leader_board_request.g.dart';

LeaderBoardRequest leaderBoardRequestFromJson(String str) => LeaderBoardRequest.fromJson(json.decode(str));

String leaderBoardRequestToJson(LeaderBoardRequest data) => json.encode(data.toJson());

@JsonSerializable()
class LeaderBoardRequest {
  @JsonKey(name: "monthYear")
  String? monthYear;
  @JsonKey(name: "userType")
  String? userType;
  @JsonKey(name: "searchKeyword")
  String? searchKeyword;
  @JsonKey(name: "sortOrder")
  String? sortOrder;
  @JsonKey(name: "achievedMin")
  int? achievedMin;
  @JsonKey(name: "achievedMax")
  int? achievedMax;
  @JsonKey(name: "zone")
  String? zone;
  @JsonKey(name: "state")
  String? state;
  @JsonKey(name: "city")
  String? city;
  @JsonKey(name: "pageIndex")
  int? pageIndex;
  @JsonKey(name: "pageSize")
  int? pageSize;

  LeaderBoardRequest({
    this.monthYear,
    this.userType,
    this.searchKeyword,
    this.sortOrder,
    this.achievedMin,
    this.achievedMax,
    this.zone,
    this.state,
    this.city,
    this.pageIndex,
    this.pageSize,
  });

  LeaderBoardRequest copyWith({
    String? monthYear,
    String? userType,
    String? searchKeyword,
    String? sortOrder,
    int? achievedMin,
    int? achievedMax,
    String? zone,
    String? state,
    String? city,
    int? pageIndex,
    int? pageSize,
  }) =>
      LeaderBoardRequest(
        monthYear: monthYear ?? this.monthYear,
        userType: userType ?? this.userType,
        searchKeyword: searchKeyword ?? this.searchKeyword,
        sortOrder: sortOrder ?? this.sortOrder,
        achievedMin: achievedMin ?? this.achievedMin,
        achievedMax: achievedMax ?? this.achievedMax,
        zone: zone ?? this.zone,
        state: state ?? this.state,
        city: city ?? this.city,
        pageIndex: pageIndex ?? this.pageIndex,
        pageSize: pageSize ?? this.pageSize,
      );

  factory LeaderBoardRequest.fromJson(Map<String, dynamic> json) => _$LeaderBoardRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LeaderBoardRequestToJson(this);
}
