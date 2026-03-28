// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_lb_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamLbFilter _$TeamLbFilterFromJson(Map<String, dynamic> json) => TeamLbFilter(
      targetRange:
          MinMaxValues.fromJson(json['targetRange'] as Map<String, dynamic>),
      sortFilterData: (json['sortFilterData'] as List<dynamic>)
          .map((e) => SortingData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TeamLbFilterToJson(TeamLbFilter instance) =>
    <String, dynamic>{
      'targetRange': instance.targetRange,
      'sortFilterData': instance.sortFilterData,
    };
