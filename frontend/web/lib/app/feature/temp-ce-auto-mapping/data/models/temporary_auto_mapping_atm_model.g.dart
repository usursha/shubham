// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'temporary_auto_mapping_atm_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TemporaryAutoMappingATMModel _$TemporaryAutoMappingATMModelFromJson(
        Map<String, dynamic> json) =>
    TemporaryAutoMappingATMModel(
      atmCode: const StringConverter().fromJson(json['atmCode']),
      address: const StringConverter().fromJson(json['address']),
      newCeUserName: const StringConverter().fromJson(json['newCeUserId']),
      fullName: const StringConverter().fromJson(json['fullName']),
      distance: (json['distance'] as num).toDouble(),
      bankName: const StringConverter().fromJson(json['bankName']),
      status: TemporaryAutoMappingATMModel._statusFromJson(
          json['status'] as String),
      city: const StringConverter().fromJson(json['city']),
      newCeId: (json['newCeId'] as num).toInt(),
    );

Map<String, dynamic> _$TemporaryAutoMappingATMModelToJson(
        TemporaryAutoMappingATMModel instance) =>
    <String, dynamic>{
      'atmCode': const StringConverter().toJson(instance.atmCode),
      'address': const StringConverter().toJson(instance.address),
      'newCeId': instance.newCeId,
      'fullName': const StringConverter().toJson(instance.fullName),
      'distance': instance.distance,
      'bankName': const StringConverter().toJson(instance.bankName),
      'city': const StringConverter().toJson(instance.city),
      'status': TemporaryAutoMappingATMModel._statusToJson(instance.status),
      'newCeUserId': const StringConverter().toJson(instance.newCeUserName),
    };
