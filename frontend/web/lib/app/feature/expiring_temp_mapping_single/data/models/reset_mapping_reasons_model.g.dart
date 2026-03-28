// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reset_mapping_reasons_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResetMappingReasonsModel _$ResetMappingReasonsModelFromJson(
        Map<String, dynamic> json) =>
    ResetMappingReasonsModel(
      reasons:
          (json['reasons'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ResetMappingReasonsModelToJson(
        ResetMappingReasonsModel instance) =>
    <String, dynamic>{
      'reasons': instance.reasons,
    };
