import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_data_response_model.dart';

class CeWiseReportDataEntity extends Equatable {
  final int totalCount;
  final List<CeWiseReportData> data;

  const CeWiseReportDataEntity({required this.totalCount, required this.data});

  @override
  List<Object?> get props => [
        totalCount,
        data,
      ];
}
