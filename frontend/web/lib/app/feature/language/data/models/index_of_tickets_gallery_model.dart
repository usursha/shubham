import '../../domain/entities/index_of_tickets_gallery_translation.dart';

class IndexOfTicketsGalleryModel extends IndexOfTicketsGalleryTranslation {
  const IndexOfTicketsGalleryModel({
    required super.pm,
    required super.surveyTitle,
    required super.question,
    required super.additionalComment,
    required super.closedDownTicketRemarkUpdate,
  });

  factory IndexOfTicketsGalleryModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTicketsGalleryModel(
      pm: json["Index-of-Tickets-Gallery.PM"],
      surveyTitle: json["Index-of-Tickets-Gallery.Survey-title"],
      question: json["Index-of-Tickets-Gallery.Question"],
      additionalComment: json["Index-of-Tickets-Gallery.Additional-comment"],
      closedDownTicketRemarkUpdate: json["Index-of-Tickets-Gallery.Closed-down-ticket-Remark-update"],
    );
  }
}
