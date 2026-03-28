// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ce_mtd_uptime_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CEMtdUptimeModel _$CEMtdUptimeModelFromJson(Map<String, dynamic> json) =>
    CEMtdUptimeModel(
      id: json['id'] as String,
      ceWiseBankList: (json['cmWiseBankList'] as List<dynamic>?)
              ?.map((e) =>
                  CeWiseBankListModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$CEMtdUptimeModelToJson(CEMtdUptimeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cmWiseBankList': instance.ceWiseBankList,
    };

CeWiseBankListModel _$CeWiseBankListModelFromJson(Map<String, dynamic> json) =>
    CeWiseBankListModel(
      srNo: (json['srNo'] as num).toInt(),
      bankName: json['bankName'] as String,
      mtdUptime: json['mtdUptime'] as num,
      dateTime: json['dateTime'] as String,
    );

Map<String, dynamic> _$CeWiseBankListModelToJson(
        CeWiseBankListModel instance) =>
    <String, dynamic>{
      'srNo': instance.srNo,
      'bankName': instance.bankName,
      'mtdUptime': instance.mtdUptime,
      'dateTime': instance.dateTime,
    };
