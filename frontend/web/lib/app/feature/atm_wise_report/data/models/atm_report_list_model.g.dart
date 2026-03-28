// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atm_report_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AtmReportListModel _$AtmReportListModelFromJson(Map<String, dynamic> json) =>
    AtmReportListModel(
      totalCounts: (json['totalCounts'] as num).toInt(),
      data: (json['data'] as List<dynamic>)
          .map((e) => AtmReportListData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AtmReportListModelToJson(AtmReportListModel instance) =>
    <String, dynamic>{
      'totalCounts': instance.totalCounts,
      'data': instance.data,
    };

AtmReportListData _$AtmReportListDataFromJson(Map<String, dynamic> json) =>
    AtmReportListData(
      atmId: const StringConverter().fromJson(json['atmId']),
      bankName: const StringConverter().fromJson(json['bankName']),
      city: const StringConverter().fromJson(json['city']),
      address: const StringConverter().fromJson(json['address']),
      site: const StringConverter().fromJson(json['site']),
      siteId: const StringConverter().fromJson(json['siteId']),
      status: const StringConverter().fromJson(json['status']),
      installationDate:
          const StringConverter().fromJson(json['installationDate']),
      uptime: const NumConverter().fromJson(json['uptime']),
      ceFullName: const StringConverter().fromJson(json['ceFullName']),
    );

Map<String, dynamic> _$AtmReportListDataToJson(AtmReportListData instance) =>
    <String, dynamic>{
      'atmId': const StringConverter().toJson(instance.atmId),
      'bankName': const StringConverter().toJson(instance.bankName),
      'city': const StringConverter().toJson(instance.city),
      'address': const StringConverter().toJson(instance.address),
      'site': const StringConverter().toJson(instance.site),
      'siteId': const StringConverter().toJson(instance.siteId),
      'status': const StringConverter().toJson(instance.status),
      'installationDate':
          const StringConverter().toJson(instance.installationDate),
      'uptime': const NumConverter().toJson(instance.uptime),
      'ceFullName': const StringConverter().toJson(instance.ceFullName),
    };
