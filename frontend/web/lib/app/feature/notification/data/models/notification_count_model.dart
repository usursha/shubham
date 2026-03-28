import 'package:ops360/app/feature/notification/domain/entities/notification_count.dart';

class NotificationCountModel extends NotificationCount {
  const NotificationCountModel({
    required super.all,
    required super.attendance,
    required super.tickets,
    required super.leaves,
  });

  factory NotificationCountModel.fromJson(Map<String, dynamic> json) {
    return NotificationCountModel(
      all: json['totalCount'] as int? ?? 0,
      attendance: json['attendance'] as int? ?? 0,
      tickets: json['ticketCount'] as int? ?? 0,
      leaves: json['leaveCount'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'all': all,
      'attendance': attendance,
      'tickets': tickets,
      'announcements': leaves,
    };
  }

  NotificationCountModel copyWith({
    int? all,
    int? attendance,
    int? tickets,
    int? announcements,
  }) {
    return NotificationCountModel(
      all: all ?? this.all,
      attendance: attendance ?? this.attendance,
      tickets: tickets ?? this.tickets,
      leaves: announcements ?? this.leaves,
    );
  }

  factory NotificationCountModel.empty() {
    return const NotificationCountModel(
      all: 0,
      attendance: 0,
      tickets: 0,
      leaves: 0,
    );
  }

  int getCountByType(String type) {
    switch (type.toLowerCase()) {
      case 'all':
        return all;
      case 'attendance':
        return attendance;
      case 'tickets':
        return tickets;
      case 'announcements':
        return leaves;
      default:
        return 0;
    }
  }

  bool get hasNotifications => all > 0;

  bool hasNotificationsForType(String type) => getCountByType(type) > 0;
}
