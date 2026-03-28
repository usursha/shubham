import 'package:equatable/equatable.dart';

class ProfileChangePasswordTranslation extends Equatable {
  final String noOfAssignedAtm;
  final String phoneNumber;
  final String uptimeTarget;
  final String ce;
  final String emailId;
  final String mtdTxnTarget;
  final String mtdUptime;
  final String searchCe;

  const ProfileChangePasswordTranslation({
    required this.noOfAssignedAtm,
    required this.phoneNumber,
    required this.uptimeTarget,
    required this.ce,
    required this.emailId,
    required this.mtdTxnTarget,
    required this.mtdUptime,
    required this.searchCe,
  });

  @override
  List<Object?> get props => [
        noOfAssignedAtm,
        phoneNumber,
        uptimeTarget,
        ce,
        emailId,
        mtdTxnTarget,
        mtdUptime,
        searchCe,
      ];
}
