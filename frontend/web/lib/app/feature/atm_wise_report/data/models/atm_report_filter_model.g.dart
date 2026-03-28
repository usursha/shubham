// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'atm_report_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AtmReportFilterModel _$AtmReportFilterModelFromJson(
        Map<String, dynamic> json) =>
    AtmReportFilterModel(
      uptimeRanges: (json['uptimeRanges'] as List<dynamic>)
          .map((e) => UptimeRange.fromJson(e as Map<String, dynamic>))
          .toList(),
      status: (json['status'] as List<dynamic>)
          .map((e) => Status.fromJson(e as Map<String, dynamic>))
          .toList(),
      atmid: (json['atmid'] as List<dynamic>)
          .map((e) => Atmid.fromJson(e as Map<String, dynamic>))
          .toList(),
      bank: (json['bank'] as List<dynamic>)
          .map((e) => Bank.fromJson(e as Map<String, dynamic>))
          .toList(),
      sitetype: (json['sitetype'] as List<dynamic>)
          .map((e) => Sitetype.fromJson(e as Map<String, dynamic>))
          .toList(),
      city: (json['city'] as List<dynamic>)
          .map((e) => City.fromJson(e as Map<String, dynamic>))
          .toList(),
      sortbyfield: (json['sortbyfield'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      psid: (json['psid'] as List<dynamic>)
          .map((e) => Atmid.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AtmReportFilterModelToJson(
        AtmReportFilterModel instance) =>
    <String, dynamic>{
      'uptimeRanges': instance.uptimeRanges,
      'status': instance.status,
      'atmid': instance.atmid,
      'bank': instance.bank,
      'sitetype': instance.sitetype,
      'city': instance.city,
      'sortbyfield': instance.sortbyfield,
      'psid': instance.psid,
    };

Atmid _$AtmidFromJson(Map<String, dynamic> json) => Atmid(
      atmid: const StringConverter().fromJson(json['atmid']),
    );

Map<String, dynamic> _$AtmidToJson(Atmid instance) => <String, dynamic>{
      'atmid': const StringConverter().toJson(instance.atmid),
    };

Bank _$BankFromJson(Map<String, dynamic> json) => Bank(
      bank: const StringConverter().fromJson(json['bank']),
    );

Map<String, dynamic> _$BankToJson(Bank instance) => <String, dynamic>{
      'bank': const StringConverter().toJson(instance.bank),
    };

City _$CityFromJson(Map<String, dynamic> json) => City(
      city: const StringConverter().fromJson(json['city']),
    );

Map<String, dynamic> _$CityToJson(City instance) => <String, dynamic>{
      'city': const StringConverter().toJson(instance.city),
    };

Sitetype _$SitetypeFromJson(Map<String, dynamic> json) => Sitetype(
      sitetype: const StringConverter().fromJson(json['sitetype']),
    );

Map<String, dynamic> _$SitetypeToJson(Sitetype instance) => <String, dynamic>{
      'sitetype': const StringConverter().toJson(instance.sitetype),
    };

Status _$StatusFromJson(Map<String, dynamic> json) => Status(
      status: const StringConverter().fromJson(json['status']),
    );

Map<String, dynamic> _$StatusToJson(Status instance) => <String, dynamic>{
      'status': const StringConverter().toJson(instance.status),
    };

UptimeRange _$UptimeRangeFromJson(Map<String, dynamic> json) => UptimeRange(
      id: const IntConverter().fromJson(json['id']),
      name: const StringConverter().fromJson(json['name']),
      range: const StringConverter().fromJson(json['range']),
    );

Map<String, dynamic> _$UptimeRangeToJson(UptimeRange instance) =>
    <String, dynamic>{
      'id': const IntConverter().toJson(instance.id),
      'name': const StringConverter().toJson(instance.name),
      'range': const StringConverter().toJson(instance.range),
    };
