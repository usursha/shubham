
import 'package:equatable/equatable.dart';

class CE extends Equatable {
  final int srNo;
  final String channelExecutiveName;
  final String employeeCode;
  final String circleArea;
  final String availabilityStatus;
  final String assignedNumberOfATMs;
  final List<String> atmAssignedIDs;
  final String downMachines;
  final String uptimeStatus;
  final String mtdUptime;
  final String transaction;
  final String target;
  final String percentageChange;
  final int? totalRecords;
  final String city;

  const CE({
    required this.srNo,
    required this.channelExecutiveName,
    required this.employeeCode,
    required this.circleArea,
    required this.availabilityStatus,
    required this.assignedNumberOfATMs,
    required this.atmAssignedIDs,
    required this.downMachines,
    required this.uptimeStatus,
    required this.mtdUptime,
    required this.transaction,
    required this.target,
    required this.percentageChange,
    required this.totalRecords,
    required this.city,
  });

  @override
  List<Object?> get props => [
        srNo,
        channelExecutiveName,
        employeeCode,
        circleArea,
        availabilityStatus,
        assignedNumberOfATMs,
        atmAssignedIDs,
        downMachines,
        uptimeStatus,
        mtdUptime,
        transaction,
        target,
        percentageChange,
        totalRecords,
        city,
      ];
}
