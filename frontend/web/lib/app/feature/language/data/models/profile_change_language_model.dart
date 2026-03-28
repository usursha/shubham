import '../../domain/entities/profile_change_language_translation.dart';

class ProfileChangeLanguageModel extends ProfileChangeLanguageTranslation {
  const ProfileChangeLanguageModel({
    required super.search,
    required super.mtdTillDate,
    required super.dataRange,
    required super.mtdTxnAchieved,
    required super.siteType,
    required super.mtdUptime,
    required super.currentAtmId,
    required super.ticketNo,
    required super.mxdTxnTarget,
    required super.mtdTxnAchievedAlt,
    required super.bank,
    required super.atmStatus,
    required super.status,
    required super.atmId,
  });

  factory ProfileChangeLanguageModel.fromJson(Map<String, dynamic> json) {
    return ProfileChangeLanguageModel(
      search: json["Profile-change-language.Search"],
      mtdTillDate: json["Profile-change-language.MTD-till-date"],
      dataRange: json["Profile-change-language.Data-range"],
      mtdTxnAchieved: json["Profile-change-language.MTD-txn-achieved"],
      siteType: json["Profile-change-language.site-type"],
      mtdUptime: json["Profile-change-language.MTD-uptime"],
      currentAtmId: json["Profile-change-language.Current-ATM-ID"],
      ticketNo: json["Profile-change-language.Ticket-no"],
      mxdTxnTarget: json["Profile-change-language.MXD-Txn-target"],
      mtdTxnAchievedAlt: json["Profile-change-language.MTD-Txn-achieved"],
      bank: json["Profile-change-language.Bank"],
      atmStatus: json["Profile-change-language.ATM-status"],
      status: json["Profile-change-language.status"],
      atmId: json["Profile-change-language.ATM-ID"],
    );
  }
}
