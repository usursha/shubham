import '../../domain/entities/profile_navigation_translation.dart';

class ProfileNavigationModel extends ProfileNavigationTranslation {
  const ProfileNavigationModel({
    required super.subcallType,
    required super.atmId,
    required super.mtdUptime,
    required super.dueDate,
    required super.downTicketDateRange,
    required super.vendor,
    required super.owner,
    required super.ticketStatus,
    required super.bank,
    required super.ticketNumber,
    required super.dateRange,
  });

  factory ProfileNavigationModel.fromJson(Map<String, dynamic> json) {
    return ProfileNavigationModel(
      subcallType: json["Profile-Navigation.subcall-type"],
      atmId: json["Profile-Navigation.atm-id"],
      mtdUptime: json["Profile-Navigation.MTD-Uptime"],
      dueDate: json["Profile-Navigation.ue-date"],
      downTicketDateRange: json["Profile-Navigation.Down-ticket-date-range"],
      vendor: json["Profile-Navigation.vendor"],
      owner: json["Profile-Navigation.owner"],
      ticketStatus: json["Profile-Navigation.Ticket-status"],
      bank: json["Profile-Navigation.Bank"],
      ticketNumber: json["Profile-Navigation.Ticketnumber"],
      dateRange: json["Profile-Navigation.Date-range"],
    );
  }
}
