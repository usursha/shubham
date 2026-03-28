import 'package:equatable/equatable.dart';

class ReportUptimeAndTransactionProgressAtmTranslation extends Equatable {
  final String callingMode;
  final String callStatus;
  final String dateAndTimeRange;
  final String callDuration;
  final String callType;
  final String followUp;

  const ReportUptimeAndTransactionProgressAtmTranslation({
    required this.callingMode,
    required this.callStatus,
    required this.dateAndTimeRange,
    required this.callDuration,
    required this.callType,
    required this.followUp,
  });

  @override
  List<Object?> get props => [
        callingMode,
        callStatus,
        dateAndTimeRange,
        callDuration,
        callType,
        followUp,
      ];
}
