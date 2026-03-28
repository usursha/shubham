// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upcomming_leave_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpcommingLeaveModel _$UpcommingLeaveModelFromJson(Map<String, dynamic> json) =>
    UpcommingLeaveModel(
      mappings: (json['mappings'] as List<dynamic>)
          .map((e) => UpcomingLeave.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UpcommingLeaveModelToJson(
        UpcommingLeaveModel instance) =>
    <String, dynamic>{
      'mappings': instance.mappings,
    };

UpcomingLeave _$UpcomingLeaveFromJson(Map<String, dynamic> json) =>
    UpcomingLeave(
      employeeId: json['employeeId'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      leavePeriod: LeavePeriodModel.fromJson(
          json['leavePeriod'] as Map<String, dynamic>),
      atmMapping:
          AtmMappingModel.fromJson(json['atmMapping'] as Map<String, dynamic>),
      status: json['status'] as String?,
      action: json['action'] as String,
      executives: (json['executives'] as num).toInt(),
      mapData: AtmMappedModel.fromJson(json['mapData'] as Map<String, dynamic>),
      city: json['city'] as String,
      area: json['area'] as String,
    );

Map<String, dynamic> _$UpcomingLeaveToJson(UpcomingLeave instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'name': instance.name,
      'location': instance.location,
      'leavePeriod': instance.leavePeriod.toJson(),
      'atmMapping': instance.atmMapping.toJson(),
      'status': instance.status,
      'action': instance.action,
      'executives': instance.executives,
      'city': instance.city,
      'area': instance.area,
      'mapData': instance.mapData.toJson(),
    };

LeavePeriodModel _$LeavePeriodModelFromJson(Map<String, dynamic> json) =>
    LeavePeriodModel(
      from: json['from'] as String,
      to: json['to'] as String,
      days: (json['days'] as num).toInt(),
    );

Map<String, dynamic> _$LeavePeriodModelToJson(LeavePeriodModel instance) =>
    <String, dynamic>{
      'from': instance.from,
      'to': instance.to,
      'days': instance.days,
    };

AtmMappingModel _$AtmMappingModelFromJson(Map<String, dynamic> json) =>
    AtmMappingModel(
      mapped: (json['mapped'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      percentage: (json['percentage'] as num).toInt(),
    );

Map<String, dynamic> _$AtmMappingModelToJson(AtmMappingModel instance) =>
    <String, dynamic>{
      'mapped': instance.mapped,
      'total': instance.total,
      'percentage': instance.percentage,
    };
