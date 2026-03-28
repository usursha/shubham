// To parse this JSON data, do
//
//     final cmSynopsisResponse = cmSynopsisResponseFromJson(jsonString);

import 'dart:convert';

List<CmSynopsisResponse> cmSynopsisResponseFromJson(String str) => List<CmSynopsisResponse>.from(json.decode(str).map((x) => CmSynopsisResponse.fromJson(x)));

String cmSynopsisResponseToJson(List<CmSynopsisResponse> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class CmSynopsisResponse {
  dynamic id;
  String? currentStatus;
  String? timeLaps;
  int? flagStatus;
  String? channelExecutiveName;
  String? totalUptime;
  String? downMachines;
  String? visitCompletion;
  String? distanceCovered;
  int? countFlagStatus;
  int? ticketEx;
  String? trgtColourCode;
  String? sampathiTrgt;
  String? transactionachieved;
  String? target;
  double? percentageChange;
  String? ceUserName;

  CmSynopsisResponse({
    this.id,
    this.currentStatus,
    this.timeLaps,
    this.flagStatus,
    this.channelExecutiveName,
    this.totalUptime,
    this.downMachines,
    this.visitCompletion,
    this.distanceCovered,
    this.countFlagStatus,
    this.ticketEx,
    this.trgtColourCode,
    this.sampathiTrgt,
    this.transactionachieved,
    this.target,
    this.ceUserName,
    this.percentageChange
  });

  factory CmSynopsisResponse.fromJson(Map<String, dynamic> json) => CmSynopsisResponse(
    id: json["id"],
    currentStatus: json["currentStatus"],
    timeLaps: json["timeLaps"],
    flagStatus: json["flagStatus"],
    channelExecutiveName: json["channelExecutiveName"],
    totalUptime: json["totalUptime"],
    downMachines: json["downMachines"],
    visitCompletion: json["visitCompletion"],
    distanceCovered: json["distanceCovered"],
    countFlagStatus: json["countFlagStatus"],
    ticketEx: json["ticketEx"],
    trgtColourCode: json["trgtColourCode"],
    sampathiTrgt: json["sampathiTrgt"],
    transactionachieved: json["transactionachieved"],
    target: json["target"],
    percentageChange: json["percentage_change"],
    ceUserName: json["ceUserName"]
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "currentStatus": currentStatus,
    "timeLaps": timeLaps,
    "flagStatus": flagStatus,
    "channelExecutiveName": channelExecutiveName,
    "totalUptime": totalUptime,
    "downMachines": downMachines,
    "visitCompletion": visitCompletion,
    "distanceCovered": distanceCovered,
    "countFlagStatus": countFlagStatus,
    "ticketEx": ticketEx,
    "trgtColourCode": trgtColourCode,
    "sampathiTrgt": sampathiTrgt,
    "transactionachieved": transactionachieved,
    "target": target,
    "percentage_change": percentageChange,
    "ceUserName": ceUserName
  };
}
