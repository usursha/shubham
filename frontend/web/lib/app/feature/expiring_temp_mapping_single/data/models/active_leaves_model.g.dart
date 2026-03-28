// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_leaves_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActiveLeavesModel _$ActiveLeavesModelFromJson(Map<String, dynamic> json) =>
    ActiveLeavesModel(
      mappings: (json['mappings'] as List<dynamic>)
          .map((e) => ActiveLeave.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ActiveLeavesModelToJson(ActiveLeavesModel instance) =>
    <String, dynamic>{
      'mappings': instance.mappings,
    };

ActiveLeave _$ActiveLeaveFromJson(Map<String, dynamic> json) => ActiveLeave(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      location: json['location'] as String,
      startDate: json['startDate'] as String,
      endDate: json['endDate'] as String,
      atmsMapped: (json['atmsMapped'] as num).toInt(),
      temporaryExecutives: (json['temporaryExecutives'] as num).toInt(),
      mapData: AtmMappedModel.fromJson(json['mapData'] as Map<String, dynamic>),
      city: json['city'] as String,
      area: json['area'] as String,
    );

Map<String, dynamic> _$ActiveLeaveToJson(ActiveLeave instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'startDate': instance.startDate,
      'endDate': instance.endDate,
      'atmsMapped': instance.atmsMapped,
      'temporaryExecutives': instance.temporaryExecutives,
      'city': instance.city,
      'area': instance.area,
      'mapData': instance.mapData,
    };
