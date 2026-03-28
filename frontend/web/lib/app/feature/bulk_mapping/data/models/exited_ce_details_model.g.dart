// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exited_ce_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExitedCeDetailsModel _$ExitedCeDetailsModelFromJson(
        Map<String, dynamic> json) =>
    ExitedCeDetailsModel(
      userId: const IntConverter().fromJson(json['userId']),
      userName: const StringConverter().fromJson(json['userName']),
      leaveId: const IntConverter().fromJson(json['leaveId']),
      startRange: const StringConverter().fromJson(json['startRange']),
      endRange: const StringConverter().fromJson(json['endRange']),
      fullName: const StringConverter().fromJson(json['fullName']),
      emailId: const StringConverter().fromJson(json['emailId']),
      address: const StringConverter().fromJson(json['address']),
      mappedAtm: const IntConverter().fromJson(json['mappedAtm']),
      totalAtms: const IntConverter().fromJson(json['totalAtms']),
      percentageMapped:
          const StringConverter().fromJson(json['percentageMapped']),
    );

Map<String, dynamic> _$ExitedCeDetailsModelToJson(
        ExitedCeDetailsModel instance) =>
    <String, dynamic>{
      'userId': const IntConverter().toJson(instance.userId),
      'userName': const StringConverter().toJson(instance.userName),
      'leaveId': const IntConverter().toJson(instance.leaveId),
      'startRange': const StringConverter().toJson(instance.startRange),
      'endRange': const StringConverter().toJson(instance.endRange),
      'fullName': const StringConverter().toJson(instance.fullName),
      'emailId': const StringConverter().toJson(instance.emailId),
      'address': const StringConverter().toJson(instance.address),
      'mappedAtm': const IntConverter().toJson(instance.mappedAtm),
      'totalAtms': const IntConverter().toJson(instance.totalAtms),
      'percentageMapped':
          const StringConverter().toJson(instance.percentageMapped),
    };
