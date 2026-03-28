// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'temporary_auto_mapping_ce_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TemporaryAutoMappingCEModel _$TemporaryAutoMappingCEModelFromJson(
        Map<String, dynamic> json) =>
    TemporaryAutoMappingCEModel(
      ceUserId: const StringConverter().fromJson(json['ce_user_id']),
      ceUserName: const StringConverter().fromJson(json['ce_user_name']),
      city: const StringConverter().fromJson(json['city']),
      employeeCode: const StringConverter().fromJson(json['employee_code']),
      homeAddress: const StringConverter().fromJson(json['home_address']),
      atmCount: const IntConverter().fromJson(json['atm_count']),
      mappedAtm: const IntConverter().fromJson(json['mapped_atm']),
      remaining: const IntConverter().fromJson(json['remaining']),
    );

Map<String, dynamic> _$TemporaryAutoMappingCEModelToJson(
        TemporaryAutoMappingCEModel instance) =>
    <String, dynamic>{
      'ce_user_id': const StringConverter().toJson(instance.ceUserId),
      'ce_user_name': _$JsonConverterToJson<dynamic, String>(
          instance.ceUserName, const StringConverter().toJson),
      'city': const StringConverter().toJson(instance.city),
      'employee_code': const StringConverter().toJson(instance.employeeCode),
      'home_address': const StringConverter().toJson(instance.homeAddress),
      'atm_count': const IntConverter().toJson(instance.atmCount),
      'mapped_atm': const IntConverter().toJson(instance.mappedAtm),
      'remaining': const IntConverter().toJson(instance.remaining),
    };

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) =>
    value == null ? null : toJson(value);
