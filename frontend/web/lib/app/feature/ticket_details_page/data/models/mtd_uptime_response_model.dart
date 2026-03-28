// To parse this JSON data, do
//
//     final mtdUptimeResponseModel = mtdUptimeResponseModelFromJson(jsonString);

import 'dart:convert';

MtdUptimeResponseModel mtdUptimeResponseModelFromJson(String str) =>
    MtdUptimeResponseModel.fromJson(json.decode(str));

String mtdUptimeResponseModelToJson(MtdUptimeResponseModel data) =>
    json.encode(data.toJson());

class MtdUptimeResponseModel {
  int srno;
  String bankName;
  int mtdUptime;
  String dateTime;

  MtdUptimeResponseModel({
    required this.srno,
    required this.bankName,
    required this.mtdUptime,
    required this.dateTime,
  });

  factory MtdUptimeResponseModel.fromJson(Map<String, dynamic> json) =>
      MtdUptimeResponseModel(
        srno: json["srno"],
        bankName: json["bankName"],
        mtdUptime: json["mtdUptime"],
        dateTime: json["dateTime"],
      );

  Map<String, dynamic> toJson() => {
        "srno": srno,
        "bankName": bankName,
        "mtdUptime": mtdUptime,
        "dateTime": dateTime,
      };
}
