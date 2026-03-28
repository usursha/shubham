import 'package:equatable/equatable.dart';

class TicketArchiveEntity extends Equatable {
  final List<String> bankName;
  final List<String> atmId;
  final List<String> ticketNumber;
  final List<String> channelExecutive;

  const TicketArchiveEntity(
      {required this.bankName,
      required this.atmId,
      required this.channelExecutive,
      required this.ticketNumber});

  @override
  List<Object?> get props => [bankName, atmId, channelExecutive, ticketNumber];
}
