import 'package:equatable/equatable.dart';

enum NotificationType {
  announcement,
  ticket,
  leave,
}

enum NotificationStatus {
  approved,
  completed,
  pending,
  rejected,
}

class CMNotification extends Equatable {
  final String id;
  final NotificationType type;
  final String title;
  final String? description;
  final DateTime createdAt;
  final bool isRead;

  // Leave specific fields
  final int? userId;
  final DateTime? requestDate;
  final int? leaveTypeId;
  final int? reasonId;
  final int? absenceSlotId;
  final DateTime? customStartTime;
  final DateTime? customEndTime;
  final String? remarks;
  final NotificationStatus? status;

  // Ticket specific fields
  final String? comment;
  final String? createdBy;
  final DateTime? createdDate;
  final String? reason;
  final String? checkerName;
  final String? checkerComment;
  final String? atmCode;
  final String? address;
  final String? bankName;

  const CMNotification({
    required this.id,
    required this.type,
    required this.title,
    this.description,
    required this.createdAt,
    this.isRead = false,
    this.userId,
    this.requestDate,
    this.leaveTypeId,
    this.reasonId,
    this.absenceSlotId,
    this.customStartTime,
    this.customEndTime,
    this.remarks,
    this.status,
    this.comment,
    this.createdBy,
    this.createdDate,
    this.reason,
    this.checkerName,
    this.checkerComment,
    this.atmCode,
    this.address,
    this.bankName,
  });

  @override
  List<Object?> get props => [
        id,
        type,
        title,
        description,
        createdAt,
        isRead,
        userId,
        requestDate,
        leaveTypeId,
        reasonId,
        absenceSlotId,
        customStartTime,
        customEndTime,
        remarks,
        status,
        comment,
        createdBy,
        createdDate,
        reason,
        checkerName,
        checkerComment,
        atmCode,
        address,
        bankName,
      ];
}
