// To parse this JSON data, do
//
//     final mtdUptimeResponse = mtdUptimeResponseFromJson(jsonString);

import 'dart:convert';

MtdUptimeResponse mtdUptimeResponseFromJson(String str) => MtdUptimeResponse.fromJson(json.decode(str));

String mtdUptimeResponseToJson(MtdUptimeResponse data) => json.encode(data.toJson());

class MtdUptimeResponse {
  dynamic id;
  List<CmWiseBankList> cmWiseBankList;

  MtdUptimeResponse({
    required this.id,
    required this.cmWiseBankList,
  });

  factory MtdUptimeResponse.fromJson(Map<String, dynamic> json) => MtdUptimeResponse(
    id: json["id"],
    cmWiseBankList: List<CmWiseBankList>.from(json["cmWiseBankList"].map((x) => CmWiseBankList.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "cmWiseBankList": List<dynamic>.from(cmWiseBankList.map((x) => x.toJson())),
  };
}

class CmWiseBankList {
  int srNo;
  String bankName;
  double mtdUptime;
  String dateTime;

  CmWiseBankList({
    required this.srNo,
    required this.bankName,
    required this.mtdUptime,
    required this.dateTime,
  });

  factory CmWiseBankList.fromJson(Map<String, dynamic> json) => CmWiseBankList(
    srNo: json["srNo"],
    bankName: json["bankName"],
    mtdUptime: json["mtdUptime"]?.toDouble(),
    dateTime: json["dateTime"],
  );

  Map<String, dynamic> toJson() => {
    "srNo": srNo,
    "bankName": bankName,
    "mtdUptime": mtdUptime,
    "dateTime": dateTime,
  };
}
