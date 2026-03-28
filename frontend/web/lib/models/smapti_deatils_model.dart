// To parse this JSON data, do
//
//     final smaptiDetailsModel = smaptiDetailsModelFromJson(jsonString);

import 'dart:convert';

SmaptiDetailsModel smaptiDetailsModelFromJson(String str) =>
    SmaptiDetailsModel.fromJson(json.decode(str));

String smaptiDetailsModelToJson(SmaptiDetailsModel data) =>
    json.encode(data.toJson());

class SmaptiDetailsModel {
  String userId;
  String requestType;
  DateTime timeStamp;
  String responseCode;
  String status;
  String responseDescription;
  Data data;

  SmaptiDetailsModel({
    required this.userId,
    required this.requestType,
    required this.timeStamp,
    required this.responseCode,
    required this.status,
    required this.responseDescription,
    required this.data,
  });

  factory SmaptiDetailsModel.fromJson(Map<String, dynamic> json) =>
      SmaptiDetailsModel(
        userId: json["userId"],
        requestType: json["requestType"],
        timeStamp: DateTime.parse(json["timeStamp"]),
        responseCode: json["responseCode"],
        status: json["status"],
        responseDescription: json["responseDescription"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "requestType": requestType,
        "timeStamp": timeStamp.toIso8601String(),
        "responseCode": responseCode,
        "status": status,
        "responseDescription": responseDescription,
        "data": data.toJson(),
      };
}

class Data {
  UserDetails userDetails;
  ActualData actualData;
  Trend trend;
  ActionsRequired actionsRequired;
  TargetData targetData;

  Data({
    required this.userDetails,
    required this.actualData,
    required this.trend,
    required this.actionsRequired,
    required this.targetData,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        userDetails: UserDetails.fromJson(json["userDetails"]),
        actualData: ActualData.fromJson(json["actualData"]),
        trend: Trend.fromJson(json["trend"]),
        actionsRequired: ActionsRequired.fromJson(json["actionsRequired"]),
        targetData: TargetData.fromJson(json["targetData"]),
      );

  Map<String, dynamic> toJson() => {
        "userDetails": userDetails.toJson(),
        "actualData": actualData.toJson(),
        "trend": trend.toJson(),
        "actionsRequired": actionsRequired.toJson(),
        "targetData": targetData.toJson(),
      };
}

class ActionsRequired {
  int noOfMachinesDown;
  int noOfMachineTransactionDip;

  ActionsRequired({
    required this.noOfMachinesDown,
    required this.noOfMachineTransactionDip,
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
  int actualTransaction;
  double actualUpTime;

  ActualData({
    required this.actualTransaction,
    required this.actualUpTime,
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
  int totalMachinesManaged;
  int targetTransaction;
  int targetUptime;

  TargetData({
    required this.totalMachinesManaged,
    required this.targetTransaction,
    required this.targetUptime,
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
  double uptimeTrend;
  int transactionTrend;

  Trend({
    required this.uptimeTrend,
    required this.transactionTrend,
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
  String city;
  String userName;
  String userFullName;
  String role;

  UserDetails({
    required this.city,
    required this.userName,
    required this.userFullName,
    required this.role,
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
