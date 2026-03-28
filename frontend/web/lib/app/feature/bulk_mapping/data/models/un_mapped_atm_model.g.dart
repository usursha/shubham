// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'un_mapped_atm_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnMappedAtmModel _$UnMappedAtmModelFromJson(Map<String, dynamic> json) =>
    UnMappedAtmModel(
      srNo: const IntConverter().fromJson(json['srNo']),
      atmCode: const StringConverter().fromJson(json['atmCode']),
      address: const StringConverter().fromJson(json['address']),
      bankName: const StringConverter().fromJson(json['bankName']),
      city: const StringConverter().fromJson(json['city']),
      distanceFromBase:
          const StringConverter().fromJson(json['distanceFromBase']),
    );

Map<String, dynamic> _$UnMappedAtmModelToJson(UnMappedAtmModel instance) =>
    <String, dynamic>{
      'srNo': const IntConverter().toJson(instance.srNo),
      'atmCode': const StringConverter().toJson(instance.atmCode),
      'address': const StringConverter().toJson(instance.address),
      'bankName': const StringConverter().toJson(instance.bankName),
      'city': const StringConverter().toJson(instance.city),
      'distanceFromBase':
          const StringConverter().toJson(instance.distanceFromBase),
    };
