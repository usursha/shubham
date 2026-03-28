import '../../domain/entities/ce_summary.dart';

class CESummaryModel extends CESummary {
  const CESummaryModel({
    required super.userDisplayName,
    required super.dateOfBirth,
    required super.postalAddress,
    required super.mobileNo,
    required super.employeeCode,
    required super.circleArea,
    required super.userEmail,
    required super.userPhotoPath,
    required super.isScreenEnable,
    required super.isLogEnable,
  });

  factory CESummaryModel.fromJson(Map<String, dynamic> json) {
    return CESummaryModel(
      userDisplayName: (json['userDisplayName'] ?? '') as String,
      dateOfBirth: (json['dateOfBirth'] ?? '') as String,
      postalAddress: (json['postalAddress'] ?? '') as String,
      mobileNo: (json['mobileNo'] ?? '') as String,
      employeeCode: (json['employeeCode'] ?? '') as String,
      circleArea: (json['circleArea'] ?? '') as String,
      userEmail: (json['userEmail'] ?? '') as String,
      userPhotoPath: (json['userPhotoPath'] ?? '') as String,
      isScreenEnable: (json['isScreenEnable'] ?? 0) is bool
          ? ((json['isScreenEnable'] as bool) ? 1 : 0)
          : (json['isScreenEnable'] ?? 0) as int,
      isLogEnable: (json['isLogEnable'] ?? 0) is bool
          ? ((json['isLogEnable'] as bool) ? 1 : 0)
          : (json['isLogEnable'] ?? 0) as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userDisplayName': userDisplayName,
      'dateOfBirth': dateOfBirth,
      'postalAddress': postalAddress,
      'mobileNo': mobileNo,
      'employeeCode': employeeCode,
      'circleArea': circleArea,
      'userEmail': userEmail,
      'userPhotoPath': userPhotoPath,
      'isScreenEnable': isScreenEnable,
      'isLogEnable': isLogEnable,
    };
  } 
}

extension CEUserSummaryMapping on CESummaryModel {
  CESummary toEntity() {
    return CESummary(
      userDisplayName: userDisplayName,
      dateOfBirth: dateOfBirth,
      postalAddress: postalAddress,
      mobileNo: mobileNo,
      employeeCode: employeeCode,
      circleArea: circleArea,
      userEmail: userEmail,
      userPhotoPath: userPhotoPath,
      isScreenEnable: isScreenEnable,
      isLogEnable: isLogEnable,
    );
  }
}

