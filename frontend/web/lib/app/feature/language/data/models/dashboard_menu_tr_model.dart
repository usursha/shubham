import 'package:ops360/app/feature/language/domain/entities/dashboard_menu_translation.dart';

class DashboardMenuTranslationModel extends DashboardMenuTranslation {
  const DashboardMenuTranslationModel({
    required super.indexOfTickets,
    required super.downTicketActionableReportATM,
    required super.reports,
    required super.uptimeAndTransactionProgressCE,
    required super.notification,
    required super.indexOfTemporaryMappedCE,
    required super.downTicketActionableReport,
    required super.ticketHistory,
    required super.initiateCEMapping,
    required super.indexOfCE,
    required super.indexOfATM,
  });

  factory DashboardMenuTranslationModel.fromJson(Map<String, dynamic> json) {
    return DashboardMenuTranslationModel(
      indexOfTickets: json['Dasboard-Menu.Index-of-Tickets'] ?? '',
      downTicketActionableReportATM: json['Dasboard-Menu.Down-ticket-actionable-report-ATM'] ?? '',
      reports: json['Dasboard-Menu.Reports'] ?? '',
      uptimeAndTransactionProgressCE: json['Dasboard-Menu.Uptime-and-transaction-progress-CE'] ?? '',
      notification: json['Dasboard-Menu.notification'] ?? '',
      indexOfTemporaryMappedCE: json['Dasboard-Menu.Index-of-temporary-mapped-CE'] ?? '',
      downTicketActionableReport: json['Dasboard-Menu.Down-ticket-actionable-report'] ?? '',
      ticketHistory: json['Dasboard-Menu.Ticket-History'] ?? '',
      initiateCEMapping: json['Dasboard-Menu.Initiate-CE-Mapping'] ?? '',
      indexOfCE: json['Dasboard-Menu.Index-of-CE'] ?? '',
      indexOfATM: json['Dasboard-Menu.Index-of-ATM'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Dasboard-Menu.Index-of-Tickets': indexOfTickets,
      'Dasboard-Menu.Down-ticket-actionable-report-ATM': downTicketActionableReportATM,
      'Dasboard-Menu.Reports': reports,
      'Dasboard-Menu.Uptime-and-transaction-progress-CE': uptimeAndTransactionProgressCE,
      'Dasboard-Menu.notification': notification,
      'Dasboard-Menu.Index-of-temporary-mapped-CE': indexOfTemporaryMappedCE,
      'Dasboard-Menu.Down-ticket-actionable-report': downTicketActionableReport,
      'Dasboard-Menu.Ticket-History': ticketHistory,
      'Dasboard-Menu.Initiate-CE-Mapping': initiateCEMapping,
      'Dasboard-Menu.Index-of-CE': indexOfCE,
      'Dasboard-Menu.Index-of-ATM': indexOfATM,
    };
  }
}