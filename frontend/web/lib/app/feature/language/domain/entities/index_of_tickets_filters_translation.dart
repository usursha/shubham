import 'package:equatable/equatable.dart';

class IndexOfTicketsFiltersTranslation extends Equatable {
  final String filterCallType;
  final String callStatus;
  final String callDuration;
  final String callingMode;
  final String callRecording;
  final String dateAndTimeRange;

  const IndexOfTicketsFiltersTranslation({
    required this.filterCallType,
    required this.callStatus,
    required this.callDuration,
    required this.callingMode,
    required this.callRecording,
    required this.dateAndTimeRange,
  });

  @override
  List<Object?> get props => [
        filterCallType,
        callStatus,
        callDuration,
        callingMode,
        callRecording,
        dateAndTimeRange,
      ];
}
