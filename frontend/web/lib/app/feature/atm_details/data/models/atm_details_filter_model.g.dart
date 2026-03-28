// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atm_details_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AtmDetailsFilterModel _$AtmDetailsFilterModelFromJson(
        Map<String, dynamic> json) =>
    AtmDetailsFilterModel(
      ticketType: (json['ticketType'] as List<dynamic>)
          .map((e) => TicketType.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: (json['status'] as List<dynamic>)
          .map((e) => Status.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdDate: (json['createdDate'] as List<dynamic>)
          .map((e) => CreatedDate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AtmDetailsFilterModelToJson(
        AtmDetailsFilterModel instance) =>
    <String, dynamic>{
      'ticketType': instance.ticketType,
      'status': instance.status,
      'createdDate': instance.createdDate,
    };

CreatedDate _$CreatedDateFromJson(Map<String, dynamic> json) => CreatedDate(
      dateString: const StringConverter().fromJson(json['dateString']),
      count: const IntConverter().fromJson(json['count']),
    );

Map<String, dynamic> _$CreatedDateToJson(CreatedDate instance) =>
    <String, dynamic>{
      'dateString': const StringConverter().toJson(instance.dateString),
      'count': const IntConverter().toJson(instance.count),
    };

Status _$StatusFromJson(Map<String, dynamic> json) => Status(
      status: const StringConverter().fromJson(json['status']),
      count: const IntConverter().fromJson(json['count']),
    );

Map<String, dynamic> _$StatusToJson(Status instance) => <String, dynamic>{
      'status': const StringConverter().toJson(instance.status),
      'count': const IntConverter().toJson(instance.count),
    };

TicketType _$TicketTypeFromJson(Map<String, dynamic> json) => TicketType(
      id: const IntConverter().fromJson(json['id']),
      ticketType: const StringConverter().fromJson(json['ticketType']),
      count: const IntConverter().fromJson(json['count']),
    );

Map<String, dynamic> _$TicketTypeToJson(TicketType instance) =>
    <String, dynamic>{
      'id': const IntConverter().toJson(instance.id),
      'ticketType': const StringConverter().toJson(instance.ticketType),
      'count': const IntConverter().toJson(instance.count),
    };
