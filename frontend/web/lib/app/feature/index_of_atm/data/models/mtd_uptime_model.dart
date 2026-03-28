// To parse this JSON data, do
//
//     final mtdUptimeModel = mtdUptimeModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'dart:convert';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'mtd_uptime_model.g.dart';

MtdUptimeModel mtdUptimeModelFromJson(String str) => MtdUptimeModel.fromJson(json.decode(str));

String mtdUptimeModelToJson(MtdUptimeModel data) => json.encode(data.toJson());

@JsonSerializable(converters: [StringConverter()])
class MtdUptimeModel {
  @JsonKey(name: "id")
  String id;
  @JsonKey(name: "cmWiseBankList")
  List<CmWiseBankList> cmWiseBankList;

  MtdUptimeModel({
    required this.id,
    required this.cmWiseBankList,
  });

  factory MtdUptimeModel.fromJson(Map<String, dynamic> json) => _$MtdUptimeModelFromJson(json);

  Map<String, dynamic> toJson() => _$MtdUptimeModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter(), NumConverter()])
class CmWiseBankList {
  @JsonKey(name: "srNo")
  int srNo;
  @JsonKey(name: "bankName")
  String bankName;
  @JsonKey(name: "mtdUptime")
  num mtdUptime;
  @JsonKey(name: "dateTime")
  String dateTime;

  CmWiseBankList({
    required this.srNo,
    required this.bankName,
    required this.mtdUptime,
    required this.dateTime,
  });

  factory CmWiseBankList.fromJson(Map<String, dynamic> json) => _$CmWiseBankListFromJson(json);

  Map<String, dynamic> toJson() => _$CmWiseBankListToJson(this);
}
