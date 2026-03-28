import 'package:equatable/equatable.dart';

class CESummary extends Equatable {
  final String userDisplayName;
  final String dateOfBirth; 
  final String postalAddress;
  final String mobileNo;
  final String employeeCode;
  final String circleArea;
  final String userEmail;
  final String userPhotoPath;
  final int isScreenEnable;
  final int isLogEnable;

  const CESummary({
    required this.userDisplayName,
    required this.dateOfBirth,
    required this.postalAddress,
    required this.mobileNo,
    required this.employeeCode,
    required this.circleArea,
    required this.userEmail,
    required this.userPhotoPath,
    required this.isScreenEnable,
    required this.isLogEnable,
  });

  @override
  List<Object?> get props => [
        userDisplayName,
        dateOfBirth,
        postalAddress,
        mobileNo,
        employeeCode,
        circleArea,
        userEmail,
        userPhotoPath,
        isScreenEnable,
        isLogEnable,
      ]; 
}

