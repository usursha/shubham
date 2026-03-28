// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status_and_down_time_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatusAndDownTimeModel _$StatusAndDownTimeModelFromJson(
        Map<String, dynamic> json) =>
    StatusAndDownTimeModel(
      status: const StringConverter().fromJson(json['status']),
      downTime: const StringConverter().fromJson(json['downTime']),
    );

Map<String, dynamic> _$StatusAndDownTimeModelToJson(
        StatusAndDownTimeModel instance) =>
    <String, dynamic>{
      'status': const StringConverter().toJson(instance.status),
      'downTime': const StringConverter().toJson(instance.downTime),
    };
