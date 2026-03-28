
import '../../domain/entities/cm_notification.dart';

class CMNotificationModel extends CMNotification {
  const CMNotificationModel({
    required super.id,
    required super.type,
    required super.title,
    super.description,
    required super.createdAt,
    super.isRead,
    super.userId,
    super.requestDate,
    super.leaveTypeId,
    super.reasonId,
    super.absenceSlotId,
    super.customStartTime,
    super.customEndTime,
    super.remarks,
    super.status,
    super.comment,
    super.createdBy,
    super.createdDate,
    super.reason,
    super.checkerName,
    super.checkerComment,
    super.atmCode,
    super.address,
    super.bankName,
  });

  factory CMNotificationModel.fromJson(Map<String, dynamic> json) {
    NotificationType type = NotificationType.values.firstWhere(
      (e) => e.toString().split('.').last.toLowerCase() == 
             json['type'].toString().toLowerCase(),
      orElse: () => NotificationType.announcement,
    );

    NotificationStatus? status;
    if (json['status'] != null) {
      status = NotificationStatus.values.firstWhere(
        (e) => e.toString().split('.').last.toLowerCase() == 
               json['status'].toString().toLowerCase(),
        orElse: () => NotificationStatus.pending,
      );
    }

    return CMNotificationModel(
      id: json['id']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      title: _generateTitle(json, type),
      description: json['description'] as String? ?? json['comment'] as String?,
      createdAt: _parseDateTime(json['createdAt'] ?? json['createdDate']) ?? DateTime.now(),
      isRead: json['isRead'] as bool? ?? false,
      
      // Leave fields
      userId: json['userId'] as int?,
      requestDate: _parseDateTime(json['requestDate']),
      leaveTypeId: json['leaveTypeId'] as int?,
      reasonId: json['reasonId'] as int?,
      absenceSlotId: json['absenceSlotId'] as int?,
      customStartTime: _parseDateTime(json['customStartTime']),
      customEndTime: _parseDateTime(json['customEndTime']),
      remarks: json['remarks'] as String?,
      status: status,

      // Ticket fields
      comment: json['comment'] as String?,
      createdBy: json['createdBy'] as String?,
      createdDate: _parseDateTime(json['createdDate']),
      reason: json['reason'] as String?,
      checkerName: json['checkerName'] as String?,
      checkerComment: json['checkerComment'] as String?,
      atmCode: json['atmCode'] as String?,
      address: json['address'] as String?,
      bankName: json['bankName'] as String?,
    );
  }

  static DateTime? _parseDateTime(dynamic dateValue) {
    if (dateValue == null) return null;
    try {
      return DateTime.parse(dateValue.toString());
    } catch (e) {
      return null;
    }
  }

  static String _generateTitle(Map<String, dynamic> json, NotificationType type) {
    switch (type) {
      case NotificationType.leave:
        return 'Leave Request';
      case NotificationType.ticket:
        String atmCode = json['atmCode'] ?? 'Unknown ATM';
        return 'Ticket Update - $atmCode';
      case NotificationType.announcement:
      default:
        return json['title'] as String? ?? 'Notification';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString().split('.').last.toUpperCase(),
      'title': title,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'isRead': isRead,
      'userId': userId,
      'requestDate': requestDate?.toIso8601String(),
      'leaveTypeId': leaveTypeId,
      'reasonId': reasonId,
      'absenceSlotId': absenceSlotId,
      'customStartTime': customStartTime?.toIso8601String(),
      'customEndTime': customEndTime?.toIso8601String(),
      'remarks': remarks,
      'status': status?.toString().split('.').last,
      'comment': comment,
      'createdBy': createdBy,
      'createdDate': createdDate?.toIso8601String(),
      'reason': reason,
      'checkerName': checkerName,
      'checkerComment': checkerComment,
      'atmCode': atmCode,
      'address': address,
      'bankName': bankName,
    };
  }

  CMNotificationModel copyWith({
    String? id,
    NotificationType? type,
    String? title,
    String? description,
    DateTime? createdAt,
    bool? isRead,
    int? userId,
    DateTime? requestDate,
    int? leaveTypeId,
    int? reasonId,
    int? absenceSlotId,
    DateTime? customStartTime,
    DateTime? customEndTime,
    String? remarks,
    NotificationStatus? status,
    String? comment,
    String? createdBy,
    DateTime? createdDate,
    String? reason,
    String? checkerName,
    String? checkerComment,
    String? atmCode,
    String? address,
    String? bankName,
  }) {
    return CMNotificationModel(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      userId: userId ?? this.userId,
      requestDate: requestDate ?? this.requestDate,
      leaveTypeId: leaveTypeId ?? this.leaveTypeId,
      reasonId: reasonId ?? this.reasonId,
      absenceSlotId: absenceSlotId ?? this.absenceSlotId,
      customStartTime: customStartTime ?? this.customStartTime,
      customEndTime: customEndTime ?? this.customEndTime,
      remarks: remarks ?? this.remarks,
      status: status ?? this.status,
      comment: comment ?? this.comment,
      createdBy: createdBy ?? this.createdBy,
      createdDate: createdDate ?? this.createdDate,
      reason: reason ?? this.reason,
      checkerName: checkerName ?? this.checkerName,
      checkerComment: checkerComment ?? this.checkerComment,
      atmCode: atmCode ?? this.atmCode,
      address: address ?? this.address,
      bankName: bankName ?? this.bankName,
    );
  }
}
