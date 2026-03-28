// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mtd_uptime_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MtdUptimeModel _$MtdUptimeModelFromJson(Map<String, dynamic> json) =>
    MtdUptimeModel(
      id: const StringConverter().fromJson(json['id']),
      cmWiseBankList: (json['cmWiseBankList'] as List<dynamic>)
          .map((e) => CmWiseBankList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MtdUptimeModelToJson(MtdUptimeModel instance) =>
    <String, dynamic>{
      'id': const StringConverter().toJson(instance.id),
      'cmWiseBankList': instance.cmWiseBankList,
    };

CmWiseBankList _$CmWiseBankListFromJson(Map<String, dynamic> json) =>
    CmWiseBankList(
      srNo: const IntConverter().fromJson(json['srNo']),
      bankName: const StringConverter().fromJson(json['bankName']),
      mtdUptime: const NumConverter().fromJson(json['mtdUptime']),
      dateTime: const StringConverter().fromJson(json['dateTime']),
    );

Map<String, dynamic> _$CmWiseBankListToJson(CmWiseBankList instance) =>
    <String, dynamic>{
      'srNo': const IntConverter().toJson(instance.srNo),
      'bankName': const StringConverter().toJson(instance.bankName),
      'mtdUptime': const NumConverter().toJson(instance.mtdUptime),
      'dateTime': const StringConverter().toJson(instance.dateTime),
    };
