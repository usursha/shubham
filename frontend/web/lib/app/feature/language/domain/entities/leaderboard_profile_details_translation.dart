import 'package:equatable/equatable.dart';

class LeaderboardProfileDetailsTranslation extends Equatable {
  final String attachedDocumentOptional;
  final String status;
  final String time;
  final String lastVisited;
  final String currentMonth;
  final String category;
  final String resolvedBy;
  final String name;
  final String trackHistory;
  final String resolutionDate;
  final String lastMonth;
  final String current;
  final String ticketNo;

  const LeaderboardProfileDetailsTranslation({
    required this.attachedDocumentOptional,
    required this.status,
    required this.time,
    required this.lastVisited,
    required this.currentMonth,
    required this.category,
    required this.resolvedBy,
    required this.name,
    required this.trackHistory,
    required this.resolutionDate,
    required this.lastMonth,
    required this.current,
    required this.ticketNo,
  });

  @override
  List<Object?> get props => [
        attachedDocumentOptional,
        status,
        time,
        lastVisited,
        currentMonth,
        category,
        resolvedBy,
        name,
        trackHistory,
        resolutionDate,
        lastMonth,
        current,
        ticketNo,
      ];
}
