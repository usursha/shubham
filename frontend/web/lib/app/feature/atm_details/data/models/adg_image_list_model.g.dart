// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adg_image_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ADGImageListModel _$ADGImageListModelFromJson(Map<String, dynamic> json) =>
    ADGImageListModel(
      srno: const IntConverter().fromJson(json['srno']),
      ticketNumber: const StringConverter().fromJson(json['ticketNumber']),
      status: const StringConverter().fromJson(json['status']),
      ticketType: const StringConverter().fromJson(json['ticketType']),
      isFlagged: const IntConverter().fromJson(json['isFlagged']),
      hoursPassed: const StringConverter().fromJson(json['hoursPassed']),
      noOfAttachments: const IntConverter().fromJson(json['noOfAttachments']),
      thumbnailImage: const StringConverter().fromJson(json['thumbnailImage']),
    );

Map<String, dynamic> _$ADGImageListModelToJson(ADGImageListModel instance) =>
    <String, dynamic>{
      'srno': const IntConverter().toJson(instance.srno),
      'ticketNumber': const StringConverter().toJson(instance.ticketNumber),
      'status': const StringConverter().toJson(instance.status),
      'ticketType': const StringConverter().toJson(instance.ticketType),
      'isFlagged': const IntConverter().toJson(instance.isFlagged),
      'hoursPassed': const StringConverter().toJson(instance.hoursPassed),
      'noOfAttachments': const IntConverter().toJson(instance.noOfAttachments),
      'thumbnailImage': const StringConverter().toJson(instance.thumbnailImage),
    };
