// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'month_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MonthModel _$MonthModelFromJson(Map<String, dynamic> json) => MonthModel(
      srno: const IntConverter().fromJson(json['srno']),
      displayMonth: const StringConverter().fromJson(json['displayMonth']),
    );

Map<String, dynamic> _$MonthModelToJson(MonthModel instance) =>
    <String, dynamic>{
      'srno': const IntConverter().toJson(instance.srno),
      'displayMonth': const StringConverter().toJson(instance.displayMonth),
    };
