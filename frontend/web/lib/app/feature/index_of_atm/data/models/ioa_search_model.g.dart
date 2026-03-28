// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ioa_search_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IoaSearchModel _$IoaSearchModelFromJson(Map<String, dynamic> json) =>
    IoaSearchModel(
      atmid: const StringConverter().fromJson(json['atmid']),
      bankname: const StringConverter().fromJson(json['bankname']),
      address: const StringConverter().fromJson(json['address']),
    );

Map<String, dynamic> _$IoaSearchModelToJson(IoaSearchModel instance) =>
    <String, dynamic>{
      'atmid': const StringConverter().toJson(instance.atmid),
      'bankname': const StringConverter().toJson(instance.bankname),
      'address': const StringConverter().toJson(instance.address),
    };
