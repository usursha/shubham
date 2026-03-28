import '../../domain/entities/report_uptime_and_transaction_progress_atm_translation.dart';

class ReportUptimeAndTransactionProgressAtmModel extends ReportUptimeAndTransactionProgressAtmTranslation {
  const ReportUptimeAndTransactionProgressAtmModel({
    required super.callingMode,
    required super.callStatus,
    required super.dateAndTimeRange,
    required super.callDuration,
    required super.callType,
    required super.followUp,
  });

  factory ReportUptimeAndTransactionProgressAtmModel.fromJson(Map<String, dynamic> json) {
    return ReportUptimeAndTransactionProgressAtmModel(
      callingMode: json["Report-Uptime-and-transaction-progress-ATM.Calling-Mode"],
      callStatus: json["Report-Uptime-and-transaction-progress-ATM.Call-status"],
      dateAndTimeRange: json["Report-Uptime-and-transaction-progress-ATM.Date-and-time-range"],
      callDuration: json["Report-Uptime-and-transaction-progress-ATM.Call-duration"],
      callType: json["Report-Uptime-and-transaction-progress-ATM.Call-type"],
      followUp: json["Report-Uptime-and-transaction-progress-ATM.Follow-up"],
    );
  }
}
