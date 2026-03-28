// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bm_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BmFilterModel _$BmFilterModelFromJson(Map<String, dynamic> json) =>
    BmFilterModel(
      bankCounts: (json['bankCounts'] as List<dynamic>)
          .map((e) => BankCount.fromJson(e as Map<String, dynamic>))
          .toList(),
      cityCounts: (json['cityCounts'] as List<dynamic>)
          .map((e) => CityCount.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BmFilterModelToJson(BmFilterModel instance) =>
    <String, dynamic>{
      'bankCounts': instance.bankCounts,
      'cityCounts': instance.cityCounts,
    };

BankCount _$BankCountFromJson(Map<String, dynamic> json) => BankCount(
      bankName: const StringConverter().fromJson(json['bankName']),
      count: const IntConverter().fromJson(json['count']),
    );

Map<String, dynamic> _$BankCountToJson(BankCount instance) => <String, dynamic>{
      'bankName': const StringConverter().toJson(instance.bankName),
      'count': const IntConverter().toJson(instance.count),
    };

CityCount _$CityCountFromJson(Map<String, dynamic> json) => CityCount(
      cityName: const StringConverter().fromJson(json['cityName']),
      count: const IntConverter().fromJson(json['count']),
    );

Map<String, dynamic> _$CityCountToJson(CityCount instance) => <String, dynamic>{
      'cityName': const StringConverter().toJson(instance.cityName),
      'count': const IntConverter().toJson(instance.count),
    };
