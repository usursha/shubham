// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'machines_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MachinesModel _$MachinesModelFromJson(Map<String, dynamic> json) =>
    MachinesModel(
      downAtm: const IntConverter().fromJson(json['downAtm']),
      upAtm: const IntConverter().fromJson(json['upAtm']),
      totalAtm: const IntConverter().fromJson(json['totalAtm']),
    );

Map<String, dynamic> _$MachinesModelToJson(MachinesModel instance) =>
    <String, dynamic>{
      'downAtm': const IntConverter().toJson(instance.downAtm),
      'upAtm': const IntConverter().toJson(instance.upAtm),
      'totalAtm': const IntConverter().toJson(instance.totalAtm),
    };
