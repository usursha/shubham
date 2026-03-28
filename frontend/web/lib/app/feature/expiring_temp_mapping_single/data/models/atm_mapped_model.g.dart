// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atm_mapped_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AtmMappedModel _$AtmMappedModelFromJson(Map<String, dynamic> json) =>
    AtmMappedModel(
      managerName: json['managerName'] as String,
      location: json['location'] as String,
      dateRange: DateRange.fromJson(json['dateRange'] as Map<String, dynamic>),
      totalAtmsAssigned: (json['totalAtmsAssigned'] as num).toInt(),
      temporaryExecutives: (json['temporaryExecutives'] as List<dynamic>)
          .map((e) => TemporaryExecutive.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAtms: (json['totalAtms'] as num).toInt(),
    );

Map<String, dynamic> _$AtmMappedModelToJson(AtmMappedModel instance) =>
    <String, dynamic>{
      'managerName': instance.managerName,
      'location': instance.location,
      'dateRange': instance.dateRange,
      'totalAtmsAssigned': instance.totalAtmsAssigned,
      'totalAtms': instance.totalAtms,
      'temporaryExecutives': instance.temporaryExecutives,
    };

DateRange _$DateRangeFromJson(Map<String, dynamic> json) => DateRange(
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
    );

Map<String, dynamic> _$DateRangeToJson(DateRange instance) => <String, dynamic>{
      'startDate': instance.startDate,
      'endDate': instance.endDate,
    };

TemporaryExecutive _$TemporaryExecutiveFromJson(Map<String, dynamic> json) =>
    TemporaryExecutive(
      name: json['name'] as String,
      mappedCount: (json['mappedCount'] as num).toInt(),
      ceCodes:
          (json['ceCodes'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$TemporaryExecutiveToJson(TemporaryExecutive instance) =>
    <String, dynamic>{
      'name': instance.name,
      'mappedCount': instance.mappedCount,
      'ceCodes': instance.ceCodes,
    };
