import 'package:equatable/equatable.dart';

class DashboardPageTranslation extends Equatable {
  final String ess;
  final String distanceCovered;
  final String ticketRaisedTotal;
  final String nameOfCE;
  final String qc;
  final String uptimeStatus;
  final String recon;
  final String etaExpired;
  final String bankAllBanksDropDown;
  final String mtdUptimeLastUpdated;
  final String machinesAssigned;
  final String needFollowUp;
  final String present;
  final String adhoc;
  final String siteVisitCompletion;
  final String operationalDown;
  final String downMachines;
  final String incident;
  final String availabilityOfCETotal;
  final String mtdUptime;
  final String absent;
  final String sitVault;
  final String sampattiTxnVsTarget;
  final String cmSynopsisSampattiTxnLastUpdatedTravelStatus;

  const DashboardPageTranslation({
    required this.ess,
    required this.distanceCovered,
    required this.ticketRaisedTotal,
    required this.nameOfCE,
    required this.qc,
    required this.uptimeStatus,
    required this.recon,
    required this.etaExpired,
    required this.bankAllBanksDropDown,
    required this.mtdUptimeLastUpdated,
    required this.machinesAssigned,
    required this.needFollowUp,
    required this.present,
    required this.adhoc,
    required this.siteVisitCompletion,
    required this.operationalDown,
    required this.downMachines,
    required this.incident,
    required this.availabilityOfCETotal,
    required this.mtdUptime,
    required this.absent,
    required this.sitVault,
    required this.sampattiTxnVsTarget,
    required this.cmSynopsisSampattiTxnLastUpdatedTravelStatus,
  });

  @override
  List<Object?> get props => [
        ess,
        distanceCovered,
        ticketRaisedTotal,
        nameOfCE,
        qc,
        uptimeStatus,
        recon,
        etaExpired,
        bankAllBanksDropDown,
        mtdUptimeLastUpdated,
        machinesAssigned,
        needFollowUp,
        present,
        adhoc,
        siteVisitCompletion,
        operationalDown,
        downMachines,
        incident,
        availabilityOfCETotal,
        mtdUptime,
        absent,
        sitVault,
        sampattiTxnVsTarget,
        cmSynopsisSampattiTxnLastUpdatedTravelStatus,
      ];
}