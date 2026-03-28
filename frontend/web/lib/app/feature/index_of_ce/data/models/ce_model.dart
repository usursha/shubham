
import 'package:ops360/app/feature/index_of_ce/domain/entities/ce.dart';

class CEModel extends CE {
  const CEModel({
    required super.srNo,
    required super.channelExecutiveName,
    required super.employeeCode,
    required super.circleArea,
    required super.availabilityStatus,
    required super.assignedNumberOfATMs,
    required super.atmAssignedIDs,
    required super.downMachines,
    required super.uptimeStatus,
    required super.mtdUptime,
    required super.transaction,
    required super.target,
    required super.percentageChange,
    required super.totalRecords,
    required super.city,
  });

  factory CEModel.fromJson(Map<String, dynamic> json) {
    return CEModel(
      srNo: (json['srNo'] as num).toInt(),
      channelExecutiveName: json['channelExecutiveName']?.toString() ?? '',
      employeeCode: json['employeeCode']?.toString() ?? '',
      circleArea: json['circleArea']?.toString() ?? '',
      availabilityStatus: json['availabilityStatus']?.toString() ?? '',
      assignedNumberOfATMs: json['assignedNumberOfATMs']?.toString() ?? '0',
      atmAssignedIDs: (json['atmAssignedIDs'] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
      downMachines: json['downMachines']?.toString() ?? '0/0',
      uptimeStatus: json['uptimeStatus']?.toString() ?? '',
      mtdUptime: json['mtdUptime']?.toString() ?? '0%',
      transaction: json['transaction']?.toString() ?? '0',
      target: json['target']?.toString() ?? '0',
      percentageChange: json['percentageChange']?.toString() ?? '0',
      totalRecords: (json['totalRecords'] is num)
          ? (json['totalRecords'] as num).toInt()
          : null,
      city: json['city']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'srNo': srNo,
      'channelExecutiveName': channelExecutiveName,
      'employeeCode': employeeCode,
      'circleArea': circleArea,
      'availabilityStatus': availabilityStatus,
      'assignedNumberOfATMs': assignedNumberOfATMs,
      'atmAssignedIDs': atmAssignedIDs,
      'downMachines': downMachines,
      'uptimeStatus': uptimeStatus,
      'mtdUptime': mtdUptime,
      'transaction': transaction,
      'target': target,
      'percentageChange': percentageChange,
      'totalRecords': totalRecords,
      'city': city,
    };
  }
}
