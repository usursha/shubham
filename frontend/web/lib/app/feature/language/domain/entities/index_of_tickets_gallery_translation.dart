import 'package:equatable/equatable.dart';

class IndexOfTicketsGalleryTranslation extends Equatable {
  final String pm;
  final String surveyTitle;
  final String question;
  final String additionalComment;
  final String closedDownTicketRemarkUpdate;

  const IndexOfTicketsGalleryTranslation({
    required this.pm,
    required this.surveyTitle,
    required this.question,
    required this.additionalComment,
    required this.closedDownTicketRemarkUpdate,
  });

  @override
  List<Object?> get props => [
        pm,
        surveyTitle,
        question,
        additionalComment,
        closedDownTicketRemarkUpdate,
      ];
}
