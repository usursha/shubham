import '../../domain/entities/profile_change_password_translation.dart';

class ProfileChangePasswordModel extends ProfileChangePasswordTranslation {
  const ProfileChangePasswordModel({
    required super.noOfAssignedAtm,
    required super.phoneNumber,
    required super.uptimeTarget,
    required super.ce,
    required super.emailId,
    required super.mtdTxnTarget,
    required super.mtdUptime,
    required super.searchCe,
  });

  factory ProfileChangePasswordModel.fromJson(Map<String, dynamic> json) {
    return ProfileChangePasswordModel(
      noOfAssignedAtm: json["Profile-change-password.No-of-assigned-ATM"],
      phoneNumber: json["Profile-change-password.Phone-number"],
      uptimeTarget: json["Profile-change-password.Uptime-target"],
      ce: json["Profile-change-password.CE"],
      emailId: json["Profile-change-password.Email-id"],
      mtdTxnTarget: json["Profile-change-password.MTD-txn-target"],
      mtdUptime: json["Profile-change-password.MTD-Uptime"],
      searchCe: json["Profile-change-password.Search-CE"],
    );
  }
}
