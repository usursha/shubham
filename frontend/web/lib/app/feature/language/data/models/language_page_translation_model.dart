import '../../domain/entities/dashboard_page_translation.dart';

class DashboardPageTranslationModel extends DashboardPageTranslation {
  const DashboardPageTranslationModel({
    required super.ess,
    required super.distanceCovered,
    required super.ticketRaisedTotal,
    required super.nameOfCE,
    required super.qc,
    required super.uptimeStatus,
    required super.recon,
    required super.etaExpired,
    required super.bankAllBanksDropDown,
    required super.mtdUptimeLastUpdated,
    required super.machinesAssigned,
    required super.needFollowUp,
    required super.present,
    required super.adhoc,
    required super.siteVisitCompletion,
    required super.operationalDown,
    required super.downMachines,
    required super.incident,
    required super.availabilityOfCETotal,
    required super.mtdUptime,
    required super.absent,
    required super.sitVault,
    required super.sampattiTxnVsTarget,
    required super.cmSynopsisSampattiTxnLastUpdatedTravelStatus,
  });

  factory DashboardPageTranslationModel.fromJson(Map<String, dynamic> json) {
    return DashboardPageTranslationModel(
      ess: json['Dashboard-Page.ESS'] ?? '',
      distanceCovered: json['Dashboard-Page.Distance-covered'] ?? '',
      ticketRaisedTotal: json['Dashboard-Page.Ticket-Raised-Total'] ?? '',
      nameOfCE: json['Dashboard-Page.Name-of-CE'] ?? '',
      qc: json['Dashboard-Page.QC'] ?? '',
      uptimeStatus: json['Dashboard-Page.Uptime-status'] ?? '',
      recon: json['Dashboard-Page.Recon'] ?? '',
      etaExpired: json['Dashboard-Page.ETA-Expired'] ?? '',
      bankAllBanksDropDown:
          json['Dashboard-Page.Bank-All-banks-drop-down'] ?? '',
      mtdUptimeLastUpdated:
          json['Dashboard-Page.MTD-Uptime-Last-updated'] ?? '',
      machinesAssigned: json['Dashboard-Page.Machines-Assigned'] ?? '',
      needFollowUp: json['Dashboard-Page.Need-follow-up'] ?? '',
      present: json['Dashboard-Page.Present'] ?? '',
      adhoc: json['Dashboard-Page.Adhoc'] ?? '',
      siteVisitCompletion: json['Dashboard-Page.Site-Visit-Completion'] ?? '',
      operationalDown: json['Dashboard-Page.Operational-Down'] ?? '',
      downMachines: json['Dashboard-Page.Down-Machines'] ?? '',
      incident: json['Dashboard-Page.Incident'] ?? '',
      availabilityOfCETotal:
          json['Dashboard-Page.Availability-of-CE-Total'] ?? '',
      mtdUptime: json['Dashboard-Page.MTD-Uptime'] ?? '',
      absent: json['Dashboard-Page.Absent'] ?? '',
      sitVault: json['Dashboard-Page.Sit-Vault'] ?? '',
      sampattiTxnVsTarget: json['Dashboard-Page.Sampatti-TXN-vs-Target'] ?? '',
      cmSynopsisSampattiTxnLastUpdatedTravelStatus: json[
              'Dashboard-Page.CM-Synopsis-Sampatti-txn-last-updated-Travel-Status'] ??
          '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Dashboard-Page.ESS': ess,
      'Dashboard-Page.Distance-covered': distanceCovered,
      'Dashboard-Page.Ticket-Raised-Total': ticketRaisedTotal,
      'Dashboard-Page.Name-of-CE': nameOfCE,
      'Dashboard-Page.QC': qc,
      'Dashboard-Page.Uptime-status': uptimeStatus,
      'Dashboard-Page.Recon': recon,
      'Dashboard-Page.ETA-Expired': etaExpired,
      'Dashboard-Page.Bank-All-banks-drop-down': bankAllBanksDropDown,
      'Dashboard-Page.MTD-Uptime-Last-updated': mtdUptimeLastUpdated,
      'Dashboard-Page.Machines-Assigned': machinesAssigned,
      'Dashboard-Page.Need-follow-up': needFollowUp,
      'Dashboard-Page.Present': present,
      'Dashboard-Page.Adhoc': adhoc,
      'Dashboard-Page.Site-Visit-Completion': siteVisitCompletion,
      'Dashboard-Page.Operational-Down': operationalDown,
      'Dashboard-Page.Down-Machines': downMachines,
      'Dashboard-Page.Incident': incident,
      'Dashboard-Page.Availability-of-CE-Total': availabilityOfCETotal,
      'Dashboard-Page.MTD-Uptime': mtdUptime,
      'Dashboard-Page.Absent': absent,
      'Dashboard-Page.Sit-Vault': sitVault,
      'Dashboard-Page.Sampatti-TXN-vs-Target': sampattiTxnVsTarget,
      'Dashboard-Page.CM-Synopsis-Sampatti-txn-last-updated-Travel-Status':
          cmSynopsisSampattiTxnLastUpdatedTravelStatus,
    };
  }
}
