import 'package:equatable/equatable.dart';

class NotificationsTranslation extends Equatable {
  final String bank;
  final String downtimeBucket;
  final String name;
  final String downtimeHrsMins;
  final String ticketStatus;
  final String owner;
  final String ticketNo;
  final String atmId;
  final String channelExecutive;

  const NotificationsTranslation({
    required this.bank,
    required this.downtimeBucket,
    required this.name,
    required this.downtimeHrsMins,
    required this.ticketStatus,
    required this.owner,
    required this.ticketNo,
    required this.atmId,
    required this.channelExecutive,
  });

  @override
  List<Object?> get props => [
        bank,
        downtimeBucket,
        name,
        downtimeHrsMins,
        ticketStatus,
        owner,
        ticketNo,
        atmId,
        channelExecutive,
      ];
}
