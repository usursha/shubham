// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bulk_ce_user_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BulkCeUserDetailsModel _$BulkCeUserDetailsModelFromJson(
        Map<String, dynamic> json) =>
    BulkCeUserDetailsModel(
      userId: const IntConverter().fromJson(json['userId']),
      userName: const StringConverter().fromJson(json['userName']),
      fullName: const StringConverter().fromJson(json['fullName']),
      address: const StringConverter().fromJson(json['address']),
      mappedAtm: const IntConverter().fromJson(json['mappedAtm']),
      assignedAtms: const IntConverter().fromJson(json['assignedAtms']),
      remainingAtms: const IntConverter().fromJson(json['remainingAtms']),
      city: const StringConverter().fromJson(json['city']),
      profilePic: const StringConverter().fromJson(json['profilepic']),
    );

Map<String, dynamic> _$BulkCeUserDetailsModelToJson(
        BulkCeUserDetailsModel instance) =>
    <String, dynamic>{
      'userId': const IntConverter().toJson(instance.userId),
      'userName': const StringConverter().toJson(instance.userName),
      'fullName': const StringConverter().toJson(instance.fullName),
      'address': const StringConverter().toJson(instance.address),
      'mappedAtm': const IntConverter().toJson(instance.mappedAtm),
      'assignedAtms': const IntConverter().toJson(instance.assignedAtms),
      'remainingAtms': const IntConverter().toJson(instance.remainingAtms),
      'city': const StringConverter().toJson(instance.city),
      'profilepic': const StringConverter().toJson(instance.profilePic),
    };
