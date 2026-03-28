// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ce_up_down_count_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CEUpDownCountModel _$CEUpDownCountModelFromJson(Map<String, dynamic> json) =>
    CEUpDownCountModel(
      downAtm: (json['downAtm'] as num?)?.toInt() ?? 0,
      upAtm: (json['upAtm'] as num?)?.toInt() ?? 0,
      totalAtm: (json['totalAtm'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$CEUpDownCountModelToJson(CEUpDownCountModel instance) =>
    <String, dynamic>{
      'downAtm': instance.downAtm,
      'upAtm': instance.upAtm,
      'totalAtm': instance.totalAtm,
    };
