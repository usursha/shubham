import 'package:equatable/equatable.dart';

class CeWiseReportDateEntity extends Equatable {
  final String lastTxnUpdatedDate;
  final String mtdUptimeUpdatedDate;

  const CeWiseReportDateEntity(
      {required this.lastTxnUpdatedDate, required this.mtdUptimeUpdatedDate});

  @override
  List<Object?> get props => [
        lastTxnUpdatedDate,
        mtdUptimeUpdatedDate,
      ];
}
