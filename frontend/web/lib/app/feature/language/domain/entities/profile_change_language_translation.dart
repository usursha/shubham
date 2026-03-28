import 'package:equatable/equatable.dart';

class ProfileChangeLanguageTranslation extends Equatable {
  final String search;
  final String mtdTillDate;
  final String dataRange;
  final String mtdTxnAchieved;
  final String siteType;
  final String mtdUptime;
  final String currentAtmId;
  final String ticketNo;
  final String mxdTxnTarget;
  final String mtdTxnAchievedAlt;
  final String bank;
  final String atmStatus;
  final String status;
  final String atmId;

  const ProfileChangeLanguageTranslation({
    required this.search,
    required this.mtdTillDate,
    required this.dataRange,
    required this.mtdTxnAchieved,
    required this.siteType,
    required this.mtdUptime,
    required this.currentAtmId,
    required this.ticketNo,
    required this.mxdTxnTarget,
    required this.mtdTxnAchievedAlt,
    required this.bank,
    required this.atmStatus,
    required this.status,
    required this.atmId,
  });

  @override
  List<Object?> get props => [
        search,
        mtdTillDate,
        dataRange,
        mtdTxnAchieved,
        siteType,
        mtdUptime,
        currentAtmId,
        ticketNo,
        mxdTxnTarget,
        mtdTxnAchievedAlt,
        bank,
        atmStatus,
        status,
        atmId,
      ];
}
