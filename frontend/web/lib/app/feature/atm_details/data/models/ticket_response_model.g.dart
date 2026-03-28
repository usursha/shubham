// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketResponseModel _$TicketResponseModelFromJson(Map<String, dynamic> json) =>
    TicketResponseModel(
      totalRecords: json['totalRecords'] as String,
      currentPage: json['currentPage'] as String,
      pageSize: json['pageSize'] as String,
      totalPages: json['totalPages'] as String,
      data:
          TicketDataWrapperModel.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TicketResponseModelToJson(
        TicketResponseModel instance) =>
    <String, dynamic>{
      'totalRecords': instance.totalRecords,
      'currentPage': instance.currentPage,
      'pageSize': instance.pageSize,
      'totalPages': instance.totalPages,
      'data': instance.data,
    };

TicketDataWrapperModel _$TicketDataWrapperModelFromJson(
        Map<String, dynamic> json) =>
    TicketDataWrapperModel(
      totalCount: json['totalCount'] as String,
      ticketData: (json['ticketData'] as List<dynamic>)
          .map((e) => TicketItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TicketDataWrapperModelToJson(
        TicketDataWrapperModel instance) =>
    <String, dynamic>{
      'totalCount': instance.totalCount,
      'ticketData': instance.ticketData,
    };

TicketItemModel _$TicketItemModelFromJson(Map<String, dynamic> json) =>
    TicketItemModel(
      rno: const StringConverter().fromJson(json['rno']),
      srno: const StringConverter().fromJson(json['srno']),
      customer: const StringConverter().fromJson(json['customer']),
      equipmentId: const StringConverter().fromJson(json['equipmentId']),
      model: const StringConverter().fromJson(json['model']),
      atmCategory: const StringConverter().fromJson(json['atmCategory']),
      atmClassification:
          const StringConverter().fromJson(json['atmClassification']),
      callDate: const StringConverter().fromJson(json['callDate']),
      createdDate: const StringConverter().fromJson(json['createdDate']),
      callType: const StringConverter().fromJson(json['callType']),
      subCallType: const StringConverter().fromJson(json['subCallType']),
      completionDateWithTime:
          const StringConverter().fromJson(json['completionDateWithTime']),
      downtimeInMins: const IntConverter().fromJson(json['downtimeInMins']),
      vendor: const StringConverter().fromJson(json['vendor']),
      serviceCode: const StringConverter().fromJson(json['serviceCode']),
      diagnosis: const StringConverter().fromJson(json['diagnosis']),
      eventCode: const StringConverter().fromJson(json['eventCode']),
      helpdeskName: const StringConverter().fromJson(json['helpdeskName']),
      lastAllocatedTime:
          const StringConverter().fromJson(json['lastAllocatedTime']),
      lastComment: const StringConverter().fromJson(json['lastComment']),
      lastActivity: const StringConverter().fromJson(json['lastActivity']),
      status: const StringConverter().fromJson(json['status']),
      subStatus: const StringConverter().fromJson(json['subStatus']),
      ro: const StringConverter().fromJson(json['ro']),
      site: const StringConverter().fromJson(json['site']),
      address: const StringConverter().fromJson(json['address']),
      city: const StringConverter().fromJson(json['city']),
      locationName: const StringConverter().fromJson(json['locationName']),
      state: const StringConverter().fromJson(json['state']),
      nextFollowUp: const StringConverter().fromJson(json['nextFollowUp']),
      etaDateTime: const StringConverter().fromJson(json['etaDateTime']),
      owner: const StringConverter().fromJson(json['owner']),
      customerRemark: const StringConverter().fromJson(json['customerRemark']),
      ticketSource: const StringConverter().fromJson(json['ticketSource']),
      formattedDowntime:
          const StringConverter().fromJson(json['formattedDowntime']),
      ageingDays: const IntConverter().fromJson(json['ageingDays']),
      atmStatus: const StringConverter().fromJson(json['atmStatus']),
      ceUserId: const StringConverter().fromJson(json['ceUserId']),
      flagStatus: const StringConverter().fromJson(json['flagStatus']),
    );

Map<String, dynamic> _$TicketItemModelToJson(TicketItemModel instance) =>
    <String, dynamic>{
      'rno': const StringConverter().toJson(instance.rno),
      'srno': const StringConverter().toJson(instance.srno),
      'customer': const StringConverter().toJson(instance.customer),
      'equipmentId': const StringConverter().toJson(instance.equipmentId),
      'model': const StringConverter().toJson(instance.model),
      'atmCategory': const StringConverter().toJson(instance.atmCategory),
      'atmClassification':
          const StringConverter().toJson(instance.atmClassification),
      'callDate': const StringConverter().toJson(instance.callDate),
      'createdDate': const StringConverter().toJson(instance.createdDate),
      'callType': const StringConverter().toJson(instance.callType),
      'subCallType': const StringConverter().toJson(instance.subCallType),
      'completionDateWithTime':
          const StringConverter().toJson(instance.completionDateWithTime),
      'downtimeInMins': const IntConverter().toJson(instance.downtimeInMins),
      'vendor': const StringConverter().toJson(instance.vendor),
      'serviceCode': const StringConverter().toJson(instance.serviceCode),
      'diagnosis': const StringConverter().toJson(instance.diagnosis),
      'eventCode': const StringConverter().toJson(instance.eventCode),
      'helpdeskName': const StringConverter().toJson(instance.helpdeskName),
      'lastAllocatedTime':
          const StringConverter().toJson(instance.lastAllocatedTime),
      'lastComment': _$JsonConverterToJson<dynamic, String>(
          instance.lastComment, const StringConverter().toJson),
      'lastActivity': _$JsonConverterToJson<dynamic, String>(
          instance.lastActivity, const StringConverter().toJson),
      'status': const StringConverter().toJson(instance.status),
      'subStatus': _$JsonConverterToJson<dynamic, String>(
          instance.subStatus, const StringConverter().toJson),
      'ro': const StringConverter().toJson(instance.ro),
      'site': const StringConverter().toJson(instance.site),
      'address': const StringConverter().toJson(instance.address),
      'city': const StringConverter().toJson(instance.city),
      'locationName': const StringConverter().toJson(instance.locationName),
      'state': const StringConverter().toJson(instance.state),
      'nextFollowUp': _$JsonConverterToJson<dynamic, String>(
          instance.nextFollowUp, const StringConverter().toJson),
      'etaDateTime': _$JsonConverterToJson<dynamic, String>(
          instance.etaDateTime, const StringConverter().toJson),
      'owner': const StringConverter().toJson(instance.owner),
      'customerRemark': _$JsonConverterToJson<dynamic, String>(
          instance.customerRemark, const StringConverter().toJson),
      'ticketSource': const StringConverter().toJson(instance.ticketSource),
      'formattedDowntime':
          const StringConverter().toJson(instance.formattedDowntime),
      'ageingDays': const IntConverter().toJson(instance.ageingDays),
      'atmStatus': const StringConverter().toJson(instance.atmStatus),
      'ceUserId': const StringConverter().toJson(instance.ceUserId),
      'flagStatus': const StringConverter().toJson(instance.flagStatus),
    };

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
