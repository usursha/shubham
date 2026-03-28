import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';



part 'ce_mtd_uptime_model.g.dart';

CEMtdUptimeModel mtdUptimeModelFromJson(String str) =>
    CEMtdUptimeModel.fromJson(json.decode(str) as Map<String, dynamic>);

String mtdUptimeModelToJson(CEMtdUptimeModel data) => json.encode(data.toJson());

@JsonSerializable(/* converters: [StringConverter()] if used project-wide */)
class CEMtdUptimeModel {
  @JsonKey(name: "id")
  final String id;

  // Renamed from cmWiseBankList -> ceWiseBankList in model too,
  // while still reading "cmWiseBankList" from API using JsonKey.name.
  @JsonKey(name: "cmWiseBankList", defaultValue: <CeWiseBankListModel>[])
  final List<CeWiseBankListModel> ceWiseBankList;

  const CEMtdUptimeModel({
    required this.id,
    this.ceWiseBankList = const [],
  });

  factory CEMtdUptimeModel.fromJson(Map<String, dynamic> json) =>
      _$CEMtdUptimeModelFromJson(json);

  Map<String, dynamic> toJson() => _$CEMtdUptimeModelToJson(this);
}

@JsonSerializable(/* converters: [StringConverter(), IntConverter(), NumConverter()] */)
class CeWiseBankListModel {
  @JsonKey(name: "srNo")
  final int srNo;

  @JsonKey(name: "bankName")
  final String bankName;

  @JsonKey(name: "mtdUptime")
  final num mtdUptime;

  @JsonKey(name: "dateTime")
  final String dateTime;

  const CeWiseBankListModel({
    required this.srNo,
    required this.bankName,
    required this.mtdUptime,
    required this.dateTime,
  });

  factory CeWiseBankListModel.fromJson(Map<String, dynamic> json) =>
      _$CeWiseBankListModelFromJson(json);

  Map<String, dynamic> toJson() => _$CeWiseBankListModelToJson(this);
}
