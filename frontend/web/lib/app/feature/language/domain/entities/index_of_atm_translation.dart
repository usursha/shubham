import 'package:equatable/equatable.dart';

class IndexOfATMTranslation extends Equatable {
  final String recon;
  final String machinestatus;
  final String galleryGrade;
  final String gallerySort;
  final String detailsGrade;
  final String ess;
  final String galleryUptimeTrend;
  final String galleryOwner;
  final String ticketRaised;
  final String openTicket;
  final String months;
  final String targetMTD;
  final String galleryMTDTxnPerformance;
  final String week;
  final String detailsBank;
  final String galleryStatus;
  final String machinesAssigned;
  final String sitVault;
  final String atmId;
  final String adhoc;
  final String alertContainsCEExpiring;
  final String galleryFilter;
  final String totalNoOfCE;
  final String down;
  final String galleryBank;
  final String ticketsUptimeStatus;
  final String incident;
  final String ticketsMTDUptime;
  final String galleryTicketAging;
  final String qc;
  final String lastUpdated;
  final String mtdUptimeLastUpdated;
  final String detailsAddress;
  final String bankAllBanksDropdown;
  final String operationalDown;
  final String transactionsGraph;
  final String currentProgress;

  const IndexOfATMTranslation({
    required this.recon,
    required this.machinestatus,
    required this.galleryGrade,
    required this.gallerySort,
    required this.detailsGrade,
    required this.ess,
    required this.galleryUptimeTrend,
    required this.galleryOwner,
    required this.ticketRaised,
    required this.openTicket,
    required this.months,
    required this.targetMTD,
    required this.galleryMTDTxnPerformance,
    required this.week,
    required this.detailsBank,
    required this.galleryStatus,
    required this.machinesAssigned,
    required this.sitVault,
    required this.atmId,
    required this.adhoc,
    required this.alertContainsCEExpiring,
    required this.galleryFilter,
    required this.totalNoOfCE,
    required this.down,
    required this.galleryBank,
    required this.ticketsUptimeStatus,
    required this.incident,
    required this.ticketsMTDUptime,
    required this.galleryTicketAging,
    required this.qc,
    required this.lastUpdated,
    required this.mtdUptimeLastUpdated,
    required this.detailsAddress,
    required this.bankAllBanksDropdown,
    required this.operationalDown,
    required this.transactionsGraph,
    required this.currentProgress,
  });

  @override
  List<Object?> get props => [
        recon,
        machinestatus,
        galleryGrade,
        gallerySort,
        detailsGrade,
        ess,
        galleryUptimeTrend,
        galleryOwner,
        ticketRaised,
        openTicket,
        months,
        targetMTD,
        galleryMTDTxnPerformance,
        week,
        detailsBank,
        galleryStatus,
        machinesAssigned,
        sitVault,
        atmId,
        adhoc,
        alertContainsCEExpiring,
        galleryFilter,
        totalNoOfCE,
        down,
        galleryBank,
        ticketsUptimeStatus,
        incident,
        ticketsMTDUptime,
        galleryTicketAging,
        qc,
        lastUpdated,
        mtdUptimeLastUpdated,
        detailsAddress,
        bankAllBanksDropdown,
        operationalDown,
        transactionsGraph,
        currentProgress,
      ];
}