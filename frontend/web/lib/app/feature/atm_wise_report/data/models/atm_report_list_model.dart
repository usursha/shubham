import 'package:meta/meta.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';
import 'dart:convert';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'atm_report_list_model.g.dart';

@JsonSerializable(converters: [StringConverter()])
class AtmReportListModel {
  @JsonKey(name: "totalCounts")
  final int totalCounts;
  @JsonKey(name: "data")
  final List<AtmReportListData> data;

  AtmReportListModel({
    required this.totalCounts,
    required this.data,
  });

  factory AtmReportListModel.fromJson(Map<String, dynamic> json) => _$AtmReportListModelFromJson(json);

  Map<String, dynamic> toJson() => _$AtmReportListModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), NumConverter()])
class AtmReportListData {
  @JsonKey(name: "atmId")
  final String atmId;
  @JsonKey(name: "bankName")
  final String bankName;
  @JsonKey(name: "city")
  final String city;
  @JsonKey(name: "address")
  final String address;
  @JsonKey(name: "site")
  final String site;
  @JsonKey(name: "siteId")
  final String siteId;
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "installationDate")
  final String installationDate;
  @JsonKey(name: "uptime")
  final num uptime;
  @JsonKey(name: "ceFullName")
  final String ceFullName;

  AtmReportListData({
    required this.atmId,
    required this.bankName,
    required this.city,
    required this.address,
    required this.site,
    required this.siteId,
    required this.status,
    required this.installationDate,
    required this.uptime,
    required this.ceFullName,
  });

  factory AtmReportListData.fromJson(Map<String, dynamic> json) => _$AtmReportListDataFromJson(json);

  Map<String, dynamic> toJson() => _$AtmReportListDataToJson(this);
}
