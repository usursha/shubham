import '../../domain/entities/leaderboard_profile_details_translation.dart';

class LeaderboardProfileDetailsModel extends LeaderboardProfileDetailsTranslation {
  const LeaderboardProfileDetailsModel({
    required super.attachedDocumentOptional,
    required super.status,
    required super.time,
    required super.lastVisited,
    required super.currentMonth,
    required super.category,
    required super.resolvedBy,
    required super.name,
    required super.trackHistory,
    required super.resolutionDate,
    required super.lastMonth,
    required super.current,
    required super.ticketNo,
  });

  factory LeaderboardProfileDetailsModel.fromJson(Map<String, dynamic> json) {
    return LeaderboardProfileDetailsModel(
      attachedDocumentOptional: json["Leaderboard-Profile-details.Attached-documnet-optional"],
      status: json["Leaderboard-Profile-details.Status"],
      time: json["Leaderboard-Profile-details.time"],
      lastVisited: json["Leaderboard-Profile-details.Last-visited"],
      currentMonth: json["Leaderboard-Profile-details.current-month"],
      category: json["Leaderboard-Profile-details.Category"],
      resolvedBy: json["Leaderboard-Profile-details.Resolved-by"],
      name: json["Leaderboard-Profile-details.Name"],
      trackHistory: json["Leaderboard-Profile-details.Track-history"],
      resolutionDate: json["Leaderboard-Profile-details.Resolution-Date"],
      lastMonth: json["Leaderboard-Profile-details.last-month"],
      current: json["Leaderboard-Profile-details.Current"],
      ticketNo: json["Leaderboard-Profile-details.Ticket-no"],
    );
  }
}
