// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_filters_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationFiltersModel _$NotificationFiltersModelFromJson(
        Map<String, dynamic> json) =>
    NotificationFiltersModel(
      sortOptions: (json['sortOptions'] as List<dynamic>)
          .map((e) => SortOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      creationDateOptions: (json['creationDateOptions'] as List<dynamic>)
          .map((e) =>
              CreationDateOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$NotificationFiltersModelToJson(
        NotificationFiltersModel instance) =>
    <String, dynamic>{
      'sortOptions': instance.sortOptions,
      'creationDateOptions': instance.creationDateOptions,
    };
