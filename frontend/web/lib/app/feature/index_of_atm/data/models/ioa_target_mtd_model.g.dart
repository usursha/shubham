// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ioa_target_mtd_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IOATargetMtdModel _$IOATargetMtdModelFromJson(Map<String, dynamic> json) =>
    IOATargetMtdModel(
      monthSummary:
          MonthSummary.fromJson(json['monthSummary'] as Map<String, dynamic>),
      weeklySummaries: WeeklySummaries.fromJson(
          json['weeklySummaries'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$IOATargetMtdModelToJson(IOATargetMtdModel instance) =>
    <String, dynamic>{
      'monthSummary': instance.monthSummary,
      'weeklySummaries': instance.weeklySummaries,
    };

MonthSummary _$MonthSummaryFromJson(Map<String, dynamic> json) => MonthSummary(
      srno: const StringConverter().fromJson(json['srno']),
      section: const StringConverter().fromJson(json['section']),
      achieved: const IntConverter().fromJson(json['achieved']),
      target: const IntConverter().fromJson(json['target']),
    );

Map<String, dynamic> _$MonthSummaryToJson(MonthSummary instance) =>
    <String, dynamic>{
      'srno': const StringConverter().toJson(instance.srno),
      'section': const StringConverter().toJson(instance.section),
      'achieved': const IntConverter().toJson(instance.achieved),
      'target': const IntConverter().toJson(instance.target),
    };

WeeklySummaries _$WeeklySummariesFromJson(Map<String, dynamic> json) =>
    WeeklySummaries(
      week1: (json['week 1'] as List<dynamic>?)
              ?.map((e) => Week.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      week2: (json['week 2'] as List<dynamic>?)
              ?.map((e) => Week.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      week3: (json['week 3'] as List<dynamic>?)
              ?.map((e) => Week.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      week4: (json['week 4'] as List<dynamic>?)
              ?.map((e) => Week.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      week5: (json['week 5'] as List<dynamic>?)
              ?.map((e) => Week.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$WeeklySummariesToJson(WeeklySummaries instance) =>
    <String, dynamic>{
      'week 1': instance.week1,
      'week 2': instance.week2,
      'week 3': instance.week3,
      'week 4': instance.week4,
      'week 5': instance.week5,
    };

Week _$WeekFromJson(Map<String, dynamic> json) => Week(
      srno: const IntConverter().fromJson(json['srno']),
      section: const StringConverter().fromJson(json['section']),
      weekNum: const IntConverter().fromJson(json['weekNum']),
      weekdayName: const StringConverter().fromJson(json['weekdayName']),
      achieved: const IntConverter().fromJson(json['achieved']),
      target: const IntConverter().fromJson(json['target']),
    );

Map<String, dynamic> _$WeekToJson(Week instance) => <String, dynamic>{
      'srno': const IntConverter().toJson(instance.srno),
      'section': const StringConverter().toJson(instance.section),
      'weekNum': const IntConverter().toJson(instance.weekNum),
      'weekdayName': const StringConverter().toJson(instance.weekdayName),
      'achieved': const IntConverter().toJson(instance.achieved),
      'target': const IntConverter().toJson(instance.target),
    };
