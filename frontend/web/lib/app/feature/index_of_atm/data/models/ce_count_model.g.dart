// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ce_count_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CeCountModel _$CeCountModelFromJson(Map<String, dynamic> json) => CeCountModel(
      id: const IntConverter().fromJson(json['id']),
      totalNoCe: const StringConverter().fromJson(json['totalNoCe']),
      activeCe: const StringConverter().fromJson(json['activeCe']),
      inactiveCe: const StringConverter().fromJson(json['inactiveCe']),
    );

Map<String, dynamic> _$CeCountModelToJson(CeCountModel instance) =>
    <String, dynamic>{
      'id': const IntConverter().toJson(instance.id),
      'totalNoCe': const StringConverter().toJson(instance.totalNoCe),
      'activeCe': const StringConverter().toJson(instance.activeCe),
      'inactiveCe': const StringConverter().toJson(instance.inactiveCe),
    };
