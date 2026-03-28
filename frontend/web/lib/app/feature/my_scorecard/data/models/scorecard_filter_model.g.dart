// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scorecard_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScoreCardFilter _$ScoreCardFilterFromJson(Map<String, dynamic> json) =>
    ScoreCardFilter(
      financialYearSummaries: (json['financialYearSummaries'] as List<dynamic>)
          .map((e) => FinancialYearSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      minMaxValues:
          MinMaxValues.fromJson(json['minMaxValues'] as Map<String, dynamic>),
      sortingData: (json['sortingData'] as List<dynamic>)
          .map((e) => SortingData.fromJson(e as Map<String, dynamic>))
          .toList(),
      userIncentives: (json['userIncentives'] as List<dynamic>)
          .map((e) => UserIncentive.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ScoreCardFilterToJson(ScoreCardFilter instance) =>
    <String, dynamic>{
      'financialYearSummaries': instance.financialYearSummaries,
      'minMaxValues': instance.minMaxValues,
      'sortingData': instance.sortingData,
      'userIncentives': instance.userIncentives,
    };

FinancialYearSummary _$FinancialYearSummaryFromJson(
        Map<String, dynamic> json) =>
    FinancialYearSummary(
      yearId: const NumConverter().fromJson(json['yearId']),
      financialYear: const StringConverter().fromJson(json['financialYear']),
      totalIncentiveAmount:
          const NumConverter().fromJson(json['totalIncentiveAmount']),
    );

Map<String, dynamic> _$FinancialYearSummaryToJson(
        FinancialYearSummary instance) =>
    <String, dynamic>{
      'yearId': const NumConverter().toJson(instance.yearId),
      'financialYear': const StringConverter().toJson(instance.financialYear),
      'totalIncentiveAmount':
          const NumConverter().toJson(instance.totalIncentiveAmount),
    };
