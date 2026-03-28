// To parse this JSON data, do
//
//     final applyFilterDataResponseModel = applyFilterDataResponseModelFromJson(jsonString);

import 'dart:convert';

ApplyFilterDataResponseModel applyFilterDataResponseModelFromJson(String str) => ApplyFilterDataResponseModel.fromJson(json.decode(str));

String applyFilterDataResponseModelToJson(ApplyFilterDataResponseModel data) => json.encode(data.toJson());

class ApplyFilterDataResponseModel {
  int count;
  List<LeaderBoardRecord> records;

  ApplyFilterDataResponseModel({
    required this.count,
    required this.records,
  });

  ApplyFilterDataResponseModel copyWith({
    int? count,
    List<LeaderBoardRecord>? records,
  }) =>
      ApplyFilterDataResponseModel(
        count: count ?? this.count,
        records: records ?? this.records,
      );

  factory ApplyFilterDataResponseModel.fromJson(Map<String, dynamic> json) => ApplyFilterDataResponseModel(
    count: json["count"],
    records: List<LeaderBoardRecord>.from(json["records"].map((x) => LeaderBoardRecord.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "count": count,
    "records": List<dynamic>.from(records.map((x) => x.toJson())),
  };
}

class LeaderBoardRecord {
  int allIndiaRank;
  List<RankChild> rankChildren;

  LeaderBoardRecord({
    required this.allIndiaRank,
    required this.rankChildren,
  });

  LeaderBoardRecord copyWith({
    int? allIndiaRank,
    List<RankChild>? rankChildren,
  }) =>
      LeaderBoardRecord(
        allIndiaRank: allIndiaRank ?? this.allIndiaRank,
        rankChildren: rankChildren ?? this.rankChildren,
      );

  factory LeaderBoardRecord.fromJson(Map<String, dynamic> json) => LeaderBoardRecord(
    allIndiaRank: json["allIndiaRank"],
    rankChildren: List<RankChild>.from(json["rankChildren"].map((x) => RankChild.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "allIndiaRank": allIndiaRank,
    "rankChildren": List<dynamic>.from(rankChildren.map((x) => x.toJson())),
  };
}

class RankChild {
  int srno;
  String fullName;
  int target;
  int achieved;
  int differenceTarget;
  String incentiveAmount;
  String consistencyAmount;
  String reward;
  String? location;
  String? reportsTo;
  String profilePicture;

  RankChild({
    required this.srno,
    required this.fullName,
    required this.target,
    required this.achieved,
    required this.differenceTarget,
    required this.incentiveAmount,
    required this.consistencyAmount,
    required this.reward,
    required this.location,
    required this.reportsTo,
    required this.profilePicture,
  });

  RankChild copyWith({
    int? srno,
    String? fullName,
    int? target,
    int? achieved,
    int? differenceTarget,
    String? incentiveAmount,
    String? consistencyAmount,
    String? reward,
    String? location,
    String? reportsTo,
    String? profilePicture,
  }) =>
      RankChild(
        srno: srno ?? this.srno,
        fullName: fullName ?? this.fullName,
        target: target ?? this.target,
        achieved: achieved ?? this.achieved,
        differenceTarget: differenceTarget ?? this.differenceTarget,
        incentiveAmount: incentiveAmount ?? this.incentiveAmount,
        consistencyAmount: consistencyAmount ?? this.consistencyAmount,
        reward: reward ?? this.reward,
        location: location ?? this.location,
        reportsTo: reportsTo ?? this.reportsTo,
        profilePicture: profilePicture ?? this.profilePicture,
      );

  factory RankChild.fromJson(Map<String, dynamic> json) => RankChild(
    srno: json["srno"] ?? 0,
    fullName: json["fullName"] ?? "",
    target: json["target"] ?? 0,
    achieved: json["achieved"] ?? 0,
    differenceTarget: json["differenceTarget"] ?? 0,
    incentiveAmount: json["incentiveAmount"] ?? "",
    consistencyAmount: json["consistencyAmount"] ?? "",
    reward: json["reward"] ?? "",
    location: json["location"] ?? "",
    reportsTo: json["reportsTo"] ?? "",
    profilePicture: json["profilePicture"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "srno": srno,
    "fullName": fullName,
    "target": target,
    "achieved": achieved,
    "differenceTarget": differenceTarget,
    "incentiveAmount": incentiveAmount,
    "consistencyAmount": consistencyAmount,
    "reward": reward,
    "location": location,
    "reportsTo": reportsTo,
    "profilePicture": profilePicture,
  };
}
