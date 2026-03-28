// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adg_image_remark_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ADGImageRemarkModel _$ADGImageRemarkModelFromJson(Map<String, dynamic> json) =>
    ADGImageRemarkModel(
      id: const IntConverter().fromJson(json['id']),
      srno: const IntConverter().fromJson(json['srno']),
      formattedEtaDateTime:
          const StringConverter().fromJson(json['formattedEtaDateTime']),
    );

Map<String, dynamic> _$ADGImageRemarkModelToJson(
        ADGImageRemarkModel instance) =>
    <String, dynamic>{
      'id': const IntConverter().toJson(instance.id),
      'srno': const IntConverter().toJson(instance.srno),
      'formattedEtaDateTime':
          const StringConverter().toJson(instance.formattedEtaDateTime),
    };
