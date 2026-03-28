import 'package:equatable/equatable.dart';

class CEProfilePageTranslation extends Equatable {
  final String mobileNo;
  final String targetMTDLastUpdated;
  final String currentProgress;
  final String emailID;
  final String down;
  final String baseAddress;
  final String listOfATMNumberOfATM;
  final String address;
  final String mtdUptime;
  final String uptimeTrend;
  final String mtdTxnPerformance;
  final String city;
  final String machines;
  final String assigned;
  final String personalDetailsCEName;
  final String months;
  final String atmID;
  final String officialDetailsEmployeeID;
  final String transactionsGraph;
  final String openTickets;
  final String circleArea;
  final String machineStatus;
  final String dob;
  final String operational;
  final String bank;
  final String week;
  final String grade;
  final String distanceCovered;
  final String uptimeStatus;
  final String siteVisitCompletion;
  final String filterSort;
  final String area;

  const CEProfilePageTranslation({
    required this.mobileNo,
    required this.targetMTDLastUpdated,
    required this.currentProgress,
    required this.emailID,
    required this.down,
    required this.baseAddress,
    required this.listOfATMNumberOfATM,
    required this.address,
    required this.mtdUptime,
    required this.uptimeTrend,
    required this.mtdTxnPerformance,
    required this.city,
    required this.machines,
    required this.assigned,
    required this.personalDetailsCEName,
    required this.months,
    required this.atmID,
    required this.officialDetailsEmployeeID,
    required this.transactionsGraph,
    required this.openTickets,
    required this.circleArea,
    required this.machineStatus,
    required this.dob,
    required this.operational,
    required this.bank,
    required this.week,
    required this.grade,
    required this.distanceCovered,
    required this.uptimeStatus,
    required this.siteVisitCompletion,
    required this.filterSort,
    required this.area,
  });

  @override
  List<Object?> get props => [
        mobileNo,
        targetMTDLastUpdated,
        currentProgress,
        emailID,
        down,
        baseAddress,
        listOfATMNumberOfATM,
        address,
        mtdUptime,
        uptimeTrend,
        mtdTxnPerformance,
        city,
        machines,
        assigned,
        personalDetailsCEName,
        months,
        atmID,
        officialDetailsEmployeeID,
        transactionsGraph,
        openTickets,
        circleArea,
        machineStatus,
        dob,
        operational,
        bank,
        week,
        grade,
        distanceCovered,
        uptimeStatus,
        siteVisitCompletion,
        filterSort,
        area,
      ];
}