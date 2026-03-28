import 'package:equatable/equatable.dart';

class DashboardMenuTranslation extends Equatable {
  final String indexOfTickets;
  final String downTicketActionableReportATM;
  final String reports;
  final String uptimeAndTransactionProgressCE;
  final String notification;
  final String indexOfTemporaryMappedCE;
  final String downTicketActionableReport;
  final String ticketHistory;
  final String initiateCEMapping;
  final String indexOfCE;
  final String indexOfATM;

  const DashboardMenuTranslation({
    required this.indexOfTickets,
    required this.downTicketActionableReportATM,
    required this.reports,
    required this.uptimeAndTransactionProgressCE,
    required this.notification,
    required this.indexOfTemporaryMappedCE,
    required this.downTicketActionableReport,
    required this.ticketHistory,
    required this.initiateCEMapping,
    required this.indexOfCE,
    required this.indexOfATM,
  });

  @override
  List<Object?> get props => [
        indexOfTickets,
        downTicketActionableReportATM,
        reports,
        uptimeAndTransactionProgressCE,
        notification,
        indexOfTemporaryMappedCE,
        downTicketActionableReport,
        ticketHistory,
        initiateCEMapping,
        indexOfCE,
        indexOfATM,
      ];
}