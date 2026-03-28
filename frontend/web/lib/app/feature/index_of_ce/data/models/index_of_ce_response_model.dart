import 'package:ops360/app/feature/index_of_ce/domain/entities/index_of_ce_response.dart';

import 'ce_model.dart';

class IndexOfCEIndexResponseModel extends IndexOfCEIndexResponse {
  const IndexOfCEIndexResponseModel({
    required super.id,
    required super.totalCount,
    required super.record,
  });

  factory IndexOfCEIndexResponseModel.fromJson(Map<String, dynamic> json) {
    return IndexOfCEIndexResponseModel(
      id: json['id'] as int?,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      record: (json['record'] as List<dynamic>? ?? [])
          .map((e) => CEModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'totalCount': totalCount,
      'record': record.map((e) {
        if (e is CEModel) return e.toJson();
        return CEModel(
          srNo: e.srNo,
          channelExecutiveName: e.channelExecutiveName,
          employeeCode: e.employeeCode,
          circleArea: e.circleArea,
          availabilityStatus: e.availabilityStatus,
          assignedNumberOfATMs: e.assignedNumberOfATMs,
          atmAssignedIDs: e.atmAssignedIDs,
          downMachines: e.downMachines,
          uptimeStatus: e.uptimeStatus,
          mtdUptime: e.mtdUptime,
          transaction: e.transaction,
          target: e.target,
          percentageChange: e.percentageChange,
          totalRecords: e.totalRecords,
          city: e.city,
        ).toJson();
      }).toList(),
    };
  }
}
