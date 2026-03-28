// To parse this JSON data, do
//
//     final dashboardSampatiResponse = dashboardSampatiResponseFromJson(jsonString);

import 'dart:convert';

DashboardSampatiResponse dashboardSampatiResponseFromJson(dynamic str) =>
    DashboardSampatiResponse.fromJson(str);

String dashboardSampatiResponseToJson(DashboardSampatiResponse data) =>
    json.encode(data.toJson());

class DashboardSampatiResponse {
  String? userId;
  String? requestType;
  String? timeStamp;
  String? responseCode;
  String? status;
  String? responseDescription;
  Data? data;

  DashboardSampatiResponse({
    this.userId,
    this.requestType,
    this.timeStamp,
    this.responseCode,
    this.status,
    this.responseDescription,
    this.data,
  });

  factory DashboardSampatiResponse.fromJson(Map<String, dynamic> json) =>
      DashboardSampatiResponse(
        userId: json["userId"] ?? "",
        requestType: json["requestType"] ?? "",
        timeStamp: json["timeStamp"] ?? "",
        responseCode: json["responseCode"] ?? "",
        status: json["status"] ?? "",
        responseDescription: json["responseDescription"] ?? "",
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "requestType": requestType,
        "timeStamp": timeStamp,
        "responseCode": responseCode,
        "status": status,
        "responseDescription": responseDescription,
        "data": data?.toJson(),
      };
}

class Data {
  UserDetails? userDetails;
  ActualData? actualData;
  Trend? trend;
  ActionsRequired? actionsRequired;
  TargetData? targetData;

  Data({
    this.userDetails,
    this.actualData,
    this.trend,
    this.actionsRequired,
    this.targetData,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        userDetails: json["userDetails"] == null
            ? null
            : UserDetails.fromJson(json["userDetails"]),
        actualData: json["actualData"] == null
            ? null
            : ActualData.fromJson(json["actualData"]),
        trend: json["trend"] == null ? null : Trend.fromJson(json["trend"]),
        actionsRequired: json["actionsRequired"] == null
            ? null
            : ActionsRequired.fromJson(json["actionsRequired"]),
        targetData: json["targetData"] == null
            ? null
            : TargetData.fromJson(json["targetData"]),
      );

  Map<String, dynamic> toJson() => {
        "userDetails": userDetails?.toJson(),
        "actualData": actualData?.toJson(),
        "trend": trend?.toJson(),
        "actionsRequired": actionsRequired?.toJson(),
        "targetData": targetData?.toJson(),
      };
}

class ActionsRequired {
  int? noOfMachinesDown;
  int? noOfMachineTransactionDip;

  ActionsRequired({
    this.noOfMachinesDown,
    this.noOfMachineTransactionDip,
  });

  factory ActionsRequired.fromJson(Map<String, dynamic> json) =>
      ActionsRequired(
        noOfMachinesDown: json["noOfMachinesDown"],
        noOfMachineTransactionDip: json["noOfMachineTransactionDip"],
      );

  Map<String, dynamic> toJson() => {
        "noOfMachinesDown": noOfMachinesDown,
        "noOfMachineTransactionDip": noOfMachineTransactionDip,
      };
}

class ActualData {
  int? actualTransaction;
  double? actualUpTime;

  ActualData({
    this.actualTransaction,
    this.actualUpTime,
  });

  factory ActualData.fromJson(Map<String, dynamic> json) => ActualData(
        actualTransaction: json["actualTransaction"],
        actualUpTime: json["actualUpTime"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "actualTransaction": actualTransaction,
        "actualUpTime": actualUpTime,
      };
}

class TargetData {
  int? totalMachinesManaged;
  int? targetTransaction;
  int? targetUptime;

  TargetData({
    this.totalMachinesManaged,
    this.targetTransaction,
    this.targetUptime,
  });

  factory TargetData.fromJson(Map<String, dynamic> json) => TargetData(
        totalMachinesManaged: json["totalMachinesManaged"],
        targetTransaction: json["targetTransaction"],
        targetUptime: json["targetUptime"],
      );

  Map<String, dynamic> toJson() => {
        "totalMachinesManaged": totalMachinesManaged,
        "targetTransaction": targetTransaction,
        "targetUptime": targetUptime,
      };
}

class Trend {
  double? uptimeTrend;
  int? transactionTrend;

  Trend({
    this.uptimeTrend,
    this.transactionTrend,
  });

  factory Trend.fromJson(Map<String, dynamic> json) => Trend(
        uptimeTrend: json["uptimeTrend"]?.toDouble(),
        transactionTrend: json["transactionTrend"],
      );

  Map<String, dynamic> toJson() => {
        "uptimeTrend": uptimeTrend,
        "transactionTrend": transactionTrend,
      };
}

class UserDetails {
  dynamic city;
  String? userName;
  String? userFullName;
  String? role;

  UserDetails({
    this.city,
    this.userName,
    this.userFullName,
    this.role,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) => UserDetails(
        city: json["city"],
        userName: json["userName"],
        userFullName: json["userFullName"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "city": city,
        "userName": userName,
        "userFullName": userFullName,
        "role": role,
      };
}
