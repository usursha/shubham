// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'index_of_atm_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IndexOfAtmFilterModel _$IndexOfAtmFilterModelFromJson(
        Map<String, dynamic> json) =>
    IndexOfAtmFilterModel(
      sortIndexOfAtmFilters: (json['sortIndexOfAtmFilters'] as List<dynamic>)
          .map((e) => SortIndexOfAtmFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      bankIndexOfAtmFilters: (json['bankIndexOfAtmFilters'] as List<dynamic>)
          .map((e) => BankIndexOfAtmFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      gradeIndexOfAtmFilters: (json['gradeIndexOfAtmFilters'] as List<dynamic>)
          .map((e) => GradeIndexOfAtmFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      atmStatusIndexOfAtmFilters:
          (json['atmStatusIndexOfAtmFilters'] as List<dynamic>)
              .map((e) =>
                  AtmStatusIndexOfAtmFilter.fromJson(e as Map<String, dynamic>))
              .toList(),
      uptimeStatusIndexOfAtmFilter: (json['uptimeStatusIndexOfAtmFilter']
              as List<dynamic>)
          .map((e) =>
              UptimeStatusIndexOfAtmFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$IndexOfAtmFilterModelToJson(
        IndexOfAtmFilterModel instance) =>
    <String, dynamic>{
      'sortIndexOfAtmFilters': instance.sortIndexOfAtmFilters,
      'bankIndexOfAtmFilters': instance.bankIndexOfAtmFilters,
      'gradeIndexOfAtmFilters': instance.gradeIndexOfAtmFilters,
      'atmStatusIndexOfAtmFilters': instance.atmStatusIndexOfAtmFilters,
      'uptimeStatusIndexOfAtmFilter': instance.uptimeStatusIndexOfAtmFilter,
    };

AtmStatusIndexOfAtmFilter _$AtmStatusIndexOfAtmFilterFromJson(
        Map<String, dynamic> json) =>
    AtmStatusIndexOfAtmFilter(
      machinStatus: const StringConverter().fromJson(json['machinStatus']),
      atmCount: const IntConverter().fromJson(json['atmCount']),
    );

Map<String, dynamic> _$AtmStatusIndexOfAtmFilterToJson(
        AtmStatusIndexOfAtmFilter instance) =>
    <String, dynamic>{
      'machinStatus': const StringConverter().toJson(instance.machinStatus),
      'atmCount': const IntConverter().toJson(instance.atmCount),
    };

BankIndexOfAtmFilter _$BankIndexOfAtmFilterFromJson(
        Map<String, dynamic> json) =>
    BankIndexOfAtmFilter(
      bank: const StringConverter().fromJson(json['bank']),
      atmCount: const IntConverter().fromJson(json['atmCount']),
    );

Map<String, dynamic> _$BankIndexOfAtmFilterToJson(
        BankIndexOfAtmFilter instance) =>
    <String, dynamic>{
      'bank': const StringConverter().toJson(instance.bank),
      'atmCount': const IntConverter().toJson(instance.atmCount),
    };

GradeIndexOfAtmFilter _$GradeIndexOfAtmFilterFromJson(
        Map<String, dynamic> json) =>
    GradeIndexOfAtmFilter(
      srNo: const IntConverter().fromJson(json['srNo']),
      grade: const StringConverter().fromJson(json['grade']),
      atmCount: const IntConverter().fromJson(json['atmCount']),
    );

Map<String, dynamic> _$GradeIndexOfAtmFilterToJson(
        GradeIndexOfAtmFilter instance) =>
    <String, dynamic>{
      'srNo': const IntConverter().toJson(instance.srNo),
      'grade': const StringConverter().toJson(instance.grade),
      'atmCount': const IntConverter().toJson(instance.atmCount),
    };

SortIndexOfAtmFilter _$SortIndexOfAtmFilterFromJson(
        Map<String, dynamic> json) =>
    SortIndexOfAtmFilter(
      sortId: const IntConverter().fromJson(json['sortId']),
      sortName: const StringConverter().fromJson(json['sortName']),
    );

Map<String, dynamic> _$SortIndexOfAtmFilterToJson(
        SortIndexOfAtmFilter instance) =>
    <String, dynamic>{
      'sortId': const IntConverter().toJson(instance.sortId),
      'sortName': const StringConverter().toJson(instance.sortName),
    };

UptimeStatusIndexOfAtmFilter _$UptimeStatusIndexOfAtmFilterFromJson(
        Map<String, dynamic> json) =>
    UptimeStatusIndexOfAtmFilter(
      srNo: const IntConverter().fromJson(json['sr_no']),
      uptimeStatus: const StringConverter().fromJson(json['uptimeStatus']),
      atmCount: const IntConverter().fromJson(json['atmCount']),
    );

Map<String, dynamic> _$UptimeStatusIndexOfAtmFilterToJson(
        UptimeStatusIndexOfAtmFilter instance) =>
    <String, dynamic>{
      'sr_no': const IntConverter().toJson(instance.srNo),
      'uptimeStatus': const StringConverter().toJson(instance.uptimeStatus),
      'atmCount': const IntConverter().toJson(instance.atmCount),
    };
