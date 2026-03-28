// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'seach_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchFilter _$SearchFilterFromJson(Map<String, dynamic> json) => SearchFilter(
      monthYearList: (json['monthYearList'] as List<dynamic>)
          .map((e) => MonthYearList.fromJson(e as Map<String, dynamic>))
          .toList(),
      ceList: (json['ceList'] as List<dynamic>)
          .map((e) => CeList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchFilterToJson(SearchFilter instance) =>
    <String, dynamic>{
      'monthYearList': instance.monthYearList,
      'ceList': instance.ceList,
    };

CeList _$CeListFromJson(Map<String, dynamic> json) => CeList(
      srNo: const NumConverter().fromJson(json['srNo']),
      ceUserId: const StringConverter().fromJson(json['ceUserId']),
      fullName: const StringConverter().fromJson(json['fullName']),
    );

Map<String, dynamic> _$CeListToJson(CeList instance) => <String, dynamic>{
      'srNo': const NumConverter().toJson(instance.srNo),
      'ceUserId': const StringConverter().toJson(instance.ceUserId),
      'fullName': const StringConverter().toJson(instance.fullName),
    };

MonthYearList _$MonthYearListFromJson(Map<String, dynamic> json) =>
    MonthYearList(
      atmceoMonthlyIncentiveId:
          const NumConverter().fromJson(json['atmceoMonthlyIncentiveId']),
      monthYear: const StringConverter().fromJson(json['monthYear']),
    );

Map<String, dynamic> _$MonthYearListToJson(MonthYearList instance) =>
    <String, dynamic>{
      'atmceoMonthlyIncentiveId':
          const NumConverter().toJson(instance.atmceoMonthlyIncentiveId),
      'monthYear': const StringConverter().toJson(instance.monthYear),
    };
