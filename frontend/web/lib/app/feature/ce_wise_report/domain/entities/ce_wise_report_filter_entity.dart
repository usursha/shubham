import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_wise_report/data/models/ce_wise_report_filter_response_model.dart';

class CeWiseReportFilterEntity extends Equatable {
  final List<UserDetail> userDetails;
  final List<Range> uptimeRanges;
  final List<Range> uptimeachievedRanges;
  final List<Range> txnRanges;
  final List<Range> txnachievedRanges;

  const CeWiseReportFilterEntity(
      {required this.userDetails,
      required this.uptimeRanges,
      required this.uptimeachievedRanges,
      required this.txnachievedRanges,
      required this.txnRanges});

  @override
  List<Object?> get props => [
        userDetails,
        uptimeRanges,
        uptimeachievedRanges,
        txnRanges,
        txnachievedRanges
      ];
}
