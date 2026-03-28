// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ce_atm_transaction_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CEATMTransactionSummaryModel _$CEATMTransactionSummaryModelFromJson(
        Map<String, dynamic> json) =>
    CEATMTransactionSummaryModel(
      monthSummary: json['monthSummary'] == null
          ? null
          : MonthSummaryModel.fromJson(
              json['monthSummary'] as Map<String, dynamic>),
      weeklySummaries: json['weeklySummaries'] == null
          ? const {}
          : CEATMTransactionSummaryModel._weeklyFromJson(
              json['weeklySummaries']),
    );

Map<String, dynamic> _$CEATMTransactionSummaryModelToJson(
        CEATMTransactionSummaryModel instance) =>
    <String, dynamic>{
      'monthSummary': instance.monthSummary?.toJson(),
      'weeklySummaries':
          CEATMTransactionSummaryModel._weeklyToJson(instance.weeklySummaries),
    };

MonthSummaryModel _$MonthSummaryModelFromJson(Map<String, dynamic> json) =>
    MonthSummaryModel(
      srno: json['srno'] as String?,
      section: json['section'] as String?,
      achieved: MonthSummaryModel._toDouble(json['achieved']),
      target: MonthSummaryModel._toDouble(json['target']),
    );

Map<String, dynamic> _$MonthSummaryModelToJson(MonthSummaryModel instance) =>
    <String, dynamic>{
      'srno': instance.srno,
      'section': instance.section,
      'achieved': instance.achieved,
      'target': instance.target,
    };

WeekdaySummaryModel _$WeekdaySummaryModelFromJson(Map<String, dynamic> json) =>
    WeekdaySummaryModel(
      srno: (json['srno'] as num?)?.toInt(),
      section: json['section'] as String?,
      weekNum: (json['weekNum'] as num?)?.toInt(),
      weekdayName: json['weekdayName'] as String?,
      achieved: MonthSummaryModel._toDouble(json['achieved']),
      target: MonthSummaryModel._toDouble(json['target']),
    );

Map<String, dynamic> _$WeekdaySummaryModelToJson(
        WeekdaySummaryModel instance) =>
    <String, dynamic>{
      'srno': instance.srno,
      'section': instance.section,
      'weekNum': instance.weekNum,
      'weekdayName': instance.weekdayName,
      'achieved': instance.achieved,
      'target': instance.target,
    };
