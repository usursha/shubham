// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adg_image_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ADGImageDetailsModel _$ADGImageDetailsModelFromJson(
        Map<String, dynamic> json) =>
    ADGImageDetailsModel(
      srNo: const IntConverter().fromJson(json['srNo']),
      atmId: const StringConverter().fromJson(json['atmId']),
      ticketNumber: const StringConverter().fromJson(json['ticketNumber']),
      createdDate: const StringConverter().fromJson(json['createdDate']),
      lastModifiedBy: const StringConverter().fromJson(json['lastModifiedBy']),
      owner: const StringConverter().fromJson(json['owner']),
      vendor: const StringConverter().fromJson(json['vendor']),
      subcallType: const StringConverter().fromJson(json['subcallType']),
      internalRemark: const StringConverter().fromJson(json['internalRemark']),
      status: const StringConverter().fromJson(json['status']),
      ticketType: const StringConverter().fromJson(json['ticketType']),
      isFlagged: const IntConverter().fromJson(json['isFlagged']),
      hoursPassed: const StringConverter().fromJson(json['hoursPassed']),
      document: const StringConverter().fromJson(json['document']),
      document1: const StringConverter().fromJson(json['document1']),
      document2: const StringConverter().fromJson(json['document2']),
      document3: const StringConverter().fromJson(json['document3']),
      document4: const StringConverter().fromJson(json['document4']),
    );

Map<String, dynamic> _$ADGImageDetailsModelToJson(
        ADGImageDetailsModel instance) =>
    <String, dynamic>{
      'srNo': const IntConverter().toJson(instance.srNo),
      'atmId': const StringConverter().toJson(instance.atmId),
      'ticketNumber': const StringConverter().toJson(instance.ticketNumber),
      'createdDate': const StringConverter().toJson(instance.createdDate),
      'lastModifiedBy': const StringConverter().toJson(instance.lastModifiedBy),
      'owner': const StringConverter().toJson(instance.owner),
      'vendor': const StringConverter().toJson(instance.vendor),
      'subcallType': const StringConverter().toJson(instance.subcallType),
      'internalRemark': const StringConverter().toJson(instance.internalRemark),
      'status': const StringConverter().toJson(instance.status),
      'ticketType': const StringConverter().toJson(instance.ticketType),
      'isFlagged': const IntConverter().toJson(instance.isFlagged),
      'hoursPassed': const StringConverter().toJson(instance.hoursPassed),
      'document': const StringConverter().toJson(instance.document),
      'document1': const StringConverter().toJson(instance.document1),
      'document2': const StringConverter().toJson(instance.document2),
      'document3': const StringConverter().toJson(instance.document3),
      'document4': const StringConverter().toJson(instance.document4),
    };
