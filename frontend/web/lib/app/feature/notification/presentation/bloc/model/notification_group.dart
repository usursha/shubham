import 'package:intl/intl.dart';

import '../../../domain/entities/cm_notification.dart';

class NotificationGroup {
  final String dateLabel;
  final List<CMNotification> notifications;

  NotificationGroup({
    required this.dateLabel,
    required this.notifications,
  });
}
