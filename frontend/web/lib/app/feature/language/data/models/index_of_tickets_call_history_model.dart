import '../../domain/entities/index_of_tickets_call_history_translation.dart';

class IndexOfTicketsCallHistoryModel extends IndexOfTicketsCallHistoryTranslation {
  const IndexOfTicketsCallHistoryModel({
    required super.additionalComment,
    required super.callingFrom,
    required super.personName,
    required super.ticketNumber,
    required super.callingMode,
    required super.call,
    required super.categories,
    required super.postResolutionImage,
    required super.dateAndTime,
    required super.callType,
    required super.callTo,
    required super.preResolution,
  });

  factory IndexOfTicketsCallHistoryModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTicketsCallHistoryModel(
      additionalComment: json["Index-of-Tickets-Call-History.Additional-comment"],
      callingFrom: json["Index-of-Tickets-Call-History.Calling-from"],
      personName: json["Index-of-Tickets-Call-History.Person-name"],
      ticketNumber: json["Index-of-Tickets-Call-History.Ticket-number"],
      callingMode: json["Index-of-Tickets-Call-History.Calling-mode"],
      call: json["Index-of-Tickets-Call-History.call"],
      categories: json["Index-of-Tickets-Call-History.Categporiies"],
      postResolutionImage: json["Index-of-Tickets-Call-History.Post-resolution-image"],
      dateAndTime: json["Index-of-Tickets-Call-History.Date-and-time"],
      callType: json["Index-of-Tickets-Call-History.Call-type"],
      callTo: json["Index-of-Tickets-Call-History.Call-to"],
      preResolution: json["Index-of-Tickets-Call-History.Pre-resolution"],
    );
  }
}
