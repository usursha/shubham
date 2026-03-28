import 'package:equatable/equatable.dart';

class IndexOfTicketsCallHistoryTranslation extends Equatable {
  final String additionalComment;
  final String callingFrom;
  final String personName;
  final String ticketNumber;
  final String callingMode;
  final String call;
  final String categories;
  final String postResolutionImage;
  final String dateAndTime;
  final String callType;
  final String callTo;
  final String preResolution;

  const IndexOfTicketsCallHistoryTranslation({
    required this.additionalComment,
    required this.callingFrom,
    required this.personName,
    required this.ticketNumber,
    required this.callingMode,
    required this.call,
    required this.categories,
    required this.postResolutionImage,
    required this.dateAndTime,
    required this.callType,
    required this.callTo,
    required this.preResolution,
  });

  @override
  List<Object?> get props => [
        additionalComment,
        callingFrom,
        personName,
        ticketNumber,
        callingMode,
        call,
        categories,
        postResolutionImage,
        dateAndTime,
        callType,
        callTo,
        preResolution,
      ];
}
