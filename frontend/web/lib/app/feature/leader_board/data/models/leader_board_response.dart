// To parse this JSON data, do
//
//     final leaderBoardResponse = leaderBoardResponseFromJson(jsonString);

import 'dart:convert';

LeaderBoardResponse leaderBoardResponseFromJson(String str) => LeaderBoardResponse.fromJson(json.decode(str));

String leaderBoardResponseToJson(LeaderBoardResponse data) => json.encode(data.toJson());

class LeaderBoardResponse {
  int? totalcounts;
  List<LeaderBoardListdatum>? filterdata;

  LeaderBoardResponse({
    this.totalcounts,
    this.filterdata,
  });

  factory LeaderBoardResponse.fromJson(Map<String, dynamic> json) => LeaderBoardResponse(
    totalcounts: json["totalcounts"],
    filterdata: json["filterdata"] == null ? [] : List<LeaderBoardListdatum>.from(json["filterdata"]!.map((x) => LeaderBoardListdatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "totalcounts": totalcounts,
    "filterdata": filterdata == null ? [] : List<dynamic>.from(filterdata!.map((x) => x.toJson())),
  };
}

class LeaderBoardListdatum {
  int? allIndiaRank;
  List<LeaderBoardInnerResponse>? children;

  LeaderBoardListdatum({
    this.allIndiaRank,
    this.children,
  });

  factory LeaderBoardListdatum.fromJson(Map<String, dynamic> json) => LeaderBoardListdatum(
    allIndiaRank: json["allIndiaRank"],
    children: json["children"] == null ? [] : List<LeaderBoardInnerResponse>.from(json["children"]!.map((x) => LeaderBoardInnerResponse.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "allIndiaRank": allIndiaRank,
    "children": children == null ? [] : List<dynamic>.from(children!.map((x) => x.toJson())),
  };
}

class LeaderBoardInnerResponse {
  int? srno;
  String? fullName;
  String? loginId;
  int? target;
  int? achieved;
  int? differenceTarget;
  String? incentiveAmount;
  String? consistencyAmount;
  String? reward;
  String? location;
  String? profileLocation;
  String? reportsTo;
  String? nationalHead;
  String? zonalHead;
  String? stateHead;
  String? channelManager;
  String? profilePic;

  LeaderBoardInnerResponse({
    this.srno,
    this.fullName,
    this.loginId,
    this.target,
    this.achieved,
    this.differenceTarget,
    this.incentiveAmount,
    this.consistencyAmount,
    this.reward,
    this.location,
    this.profileLocation,
    this.reportsTo,
    this.nationalHead,
    this.zonalHead,
    this.stateHead,
    this.channelManager,
    this.profilePic,
  });

  factory LeaderBoardInnerResponse.fromJson(Map<String, dynamic> json) => LeaderBoardInnerResponse(
    srno: json["srno"],
    fullName: json["fullName"],
    loginId: json["loginId"],
    target: json["target"],
    achieved: json["achieved"],
    differenceTarget: json["differenceTarget"],
    incentiveAmount: json["incentiveAmount"],
    consistencyAmount: json["consistencyAmount"],
    reward: json["reward"],
    location: json["location"],
    profileLocation: json["profileLocation"],
    reportsTo: json["reportsTo"],
    nationalHead: json["nationalHead"],
    zonalHead: json["zonalHead"],
    stateHead: json["stateHead"],
    channelManager: json["channelManager"],
    profilePic: json["profilePic"],
  );

  Map<String, dynamic> toJson() => {
    "srno": srno,
    "fullName": fullName,
    "loginId": loginId,
    "target": target,
    "achieved": achieved,
    "differenceTarget": differenceTarget,
    "incentiveAmount": incentiveAmount,
    "consistencyAmount": consistencyAmount,
    "reward": reward,
    "location": location,
    "profileLocation": profileLocation,
    "reportsTo": reportsTo,
    "nationalHead": nationalHead,
    "zonalHead": zonalHead,
    "stateHead": stateHead,
    "channelManager": channelManager,
    "profilePic": profilePic,
  };
}
