import '../../domain/entities/notifications_translation.dart';

class NotificationsModel extends NotificationsTranslation {
  const NotificationsModel({
    required super.bank,
    required super.downtimeBucket,
    required super.name,
    required super.downtimeHrsMins,
    required super.ticketStatus,
    required super.owner,
    required super.ticketNo,
    required super.atmId,
    required super.channelExecutive,
  });

  factory NotificationsModel.fromJson(Map<String, dynamic> json) {
    return NotificationsModel(
      bank: json["Notifications.Bank"],
      downtimeBucket: json["Notifications.Downtime-Bucket"],
      name: json["Notifications.Name"],
      downtimeHrsMins: json["Notifications.Downtime-hrs-mins"],
      ticketStatus: json["Notifications.Ticket-status"],
      owner: json["Notifications.Owner"],
      ticketNo: json["Notifications.Ticket-no"],
      atmId: json["Notifications.atm-id"],
      channelExecutive: json["Notifications.Channel-executive"],
    );
  }
}
