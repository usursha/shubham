import 'package:equatable/equatable.dart';

class ProfileNavigationTranslation extends Equatable {
  final String subcallType;
  final String atmId;
  final String mtdUptime;
  final String dueDate;
  final String downTicketDateRange;
  final String vendor;
  final String owner;
  final String ticketStatus;
  final String bank;
  final String ticketNumber;
  final String dateRange;

  const ProfileNavigationTranslation({
    required this.subcallType,
    required this.atmId,
    required this.mtdUptime,
    required this.dueDate,
    required this.downTicketDateRange,
    required this.vendor,
    required this.owner,
    required this.ticketStatus,
    required this.bank,
    required this.ticketNumber,
    required this.dateRange,
  });

  @override
  List<Object?> get props => [
        subcallType,
        atmId,
        mtdUptime,
        dueDate,
        downTicketDateRange,
        vendor,
        owner,
        ticketStatus,
        bank,
        ticketNumber,
        dateRange,
      ];
}
