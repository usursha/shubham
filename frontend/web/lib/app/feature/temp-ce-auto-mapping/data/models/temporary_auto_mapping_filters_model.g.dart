// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'temporary_auto_mapping_filters_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TemporaryAutoMappingBankFilterModel
    _$TemporaryAutoMappingBankFilterModelFromJson(Map<String, dynamic> json) =>
        TemporaryAutoMappingBankFilterModel(
          bankName: const StringConverter().fromJson(json['bankName']),
          bankCount: const IntConverter().fromJson(json['bankCount']),
        );

Map<String, dynamic> _$TemporaryAutoMappingBankFilterModelToJson(
        TemporaryAutoMappingBankFilterModel instance) =>
    <String, dynamic>{
      'bankName': const StringConverter().toJson(instance.bankName),
      'bankCount': const IntConverter().toJson(instance.bankCount),
    };

TemporaryAutoMappingCityFilterModel
    _$TemporaryAutoMappingCityFilterModelFromJson(Map<String, dynamic> json) =>
        TemporaryAutoMappingCityFilterModel(
          cityName: const StringConverter().fromJson(json['cityName']),
          cityCount: const IntConverter().fromJson(json['cityCount']),
        );

Map<String, dynamic> _$TemporaryAutoMappingCityFilterModelToJson(
        TemporaryAutoMappingCityFilterModel instance) =>
    <String, dynamic>{
      'cityName': const StringConverter().toJson(instance.cityName),
      'cityCount': const IntConverter().toJson(instance.cityCount),
    };

TemporaryAutoMappingFiltersModel _$TemporaryAutoMappingFiltersModelFromJson(
        Map<String, dynamic> json) =>
    TemporaryAutoMappingFiltersModel(
      bankFilters: (json['bank'] as List<dynamic>?)
              ?.map((e) => TemporaryAutoMappingBankFilterModel.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const [],
      cityFilters: (json['city'] as List<dynamic>?)
              ?.map((e) => TemporaryAutoMappingCityFilterModel.fromJson(
                  e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$TemporaryAutoMappingFiltersModelToJson(
        TemporaryAutoMappingFiltersModel instance) =>
    <String, dynamic>{
      'bank': instance.bankFilters,
      'city': instance.cityFilters,
    };
