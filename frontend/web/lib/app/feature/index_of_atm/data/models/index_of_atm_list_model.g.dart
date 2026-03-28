// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'index_of_atm_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CeDetaillsAtmListModel _$CeDetaillsAtmListModelFromJson(
        Map<String, dynamic> json) =>
    CeDetaillsAtmListModel(
      data: (json['record'] as List<dynamic>)
          .map((e) => AtmModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalRecords: (json['totalRecords'] as num).toInt(),
    );

Map<String, dynamic> _$CeDetaillsAtmListModelToJson(
        CeDetaillsAtmListModel instance) =>
    <String, dynamic>{
      'record': instance.data,
      'totalRecords': instance.totalRecords,
    };

IndexOfAtmListModel _$IndexOfAtmListModelFromJson(Map<String, dynamic> json) =>
    IndexOfAtmListModel(
      id: json['id'],
      data: (json['data'] as List<dynamic>)
          .map((e) => AtmModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$IndexOfAtmListModelToJson(
        IndexOfAtmListModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'data': instance.data,
      'pagination': instance.pagination,
    };

AtmModel _$AtmModelFromJson(Map<String, dynamic> json) => AtmModel(
      atmId: const StringConverter().fromJson(json['atmId']),
      bankName: const StringConverter().fromJson(json['bankName']),
      grade: const StringConverter().fromJson(json['grade']),
      address: const StringConverter().fromJson(json['address']),
      machineStatus: const StringConverter().fromJson(json['machineStatus']),
      uptimeStatus: const StringConverter().fromJson(json['uptimeStatus']),
      openTickets: const IntConverter().fromJson(json['openTickets']),
      transactionTrend:
          const StringConverter().fromJson(json['transactionTrend']),
      mtdPerformance: const StringConverter().fromJson(json['mtdPerformance']),
      uptimeTrend: const StringConverter().fromJson(json['uptimeTrend']),
      mtdUptime: const IntConverter().fromJson(json['mtdUptime']),
      channelExecutive:
          const StringConverter().fromJson(json['channelExecutive']),
      secondaryChannelExecutive:
          const StringConverter().fromJson(json['secondaryChannelExecutive']),
      lastVisitedOn: const StringConverter().fromJson(json['lastVisitedOn']),
      totalRecords: json['totalRecords'],
      totalPages: json['totalPages'],
    );

Map<String, dynamic> _$AtmModelToJson(AtmModel instance) => <String, dynamic>{
      'atmId': const StringConverter().toJson(instance.atmId),
      'bankName': const StringConverter().toJson(instance.bankName),
      'grade': const StringConverter().toJson(instance.grade),
      'address': const StringConverter().toJson(instance.address),
      'machineStatus': const StringConverter().toJson(instance.machineStatus),
      'uptimeStatus': const StringConverter().toJson(instance.uptimeStatus),
      'openTickets': const IntConverter().toJson(instance.openTickets),
      'transactionTrend':
          const StringConverter().toJson(instance.transactionTrend),
      'mtdPerformance': const StringConverter().toJson(instance.mtdPerformance),
      'uptimeTrend': const StringConverter().toJson(instance.uptimeTrend),
      'mtdUptime': const IntConverter().toJson(instance.mtdUptime),
      'channelExecutive':
          const StringConverter().toJson(instance.channelExecutive),
      'secondaryChannelExecutive':
          const StringConverter().toJson(instance.secondaryChannelExecutive),
      'lastVisitedOn': const StringConverter().toJson(instance.lastVisitedOn),
      'totalRecords': instance.totalRecords,
      'totalPages': instance.totalPages,
    };

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
      currentPage: const IntConverter().fromJson(json['currentPage']),
      pageSize: const IntConverter().fromJson(json['pageSize']),
      totalRecords: const IntConverter().fromJson(json['totalRecords']),
      totalPages: const IntConverter().fromJson(json['totalPages']),
    );

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'currentPage': const IntConverter().toJson(instance.currentPage),
      'pageSize': const IntConverter().toJson(instance.pageSize),
      'totalRecords': const IntConverter().toJson(instance.totalRecords),
      'totalPages': const IntConverter().toJson(instance.totalPages),
    };
