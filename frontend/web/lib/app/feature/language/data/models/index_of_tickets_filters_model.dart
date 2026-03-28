import '../../domain/entities/index_of_tickets_filters_translation.dart';

class IndexOfTicketsFiltersModel extends IndexOfTicketsFiltersTranslation {
  const IndexOfTicketsFiltersModel({
    required super.filterCallType,
    required super.callStatus,
    required super.callDuration,
    required super.callingMode,
    required super.callRecording,
    required super.dateAndTimeRange,
  });

  factory IndexOfTicketsFiltersModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTicketsFiltersModel(
      filterCallType: json["Index-of-Tickets-Filters.Filter-Call-type"],
      callStatus: json["Index-of-Tickets-Filters.Call-status"],
      callDuration: json["Index-of-Tickets-Filters.Call-duration"],
      callingMode: json["Index-of-Tickets-Filters.Calling-mode"],
      callRecording: json["Index-of-Tickets-Filters.callrecording"],
      dateAndTimeRange: json["Index-of-Tickets-Filters.Date-and-Time-range"],
    );
  }
}
