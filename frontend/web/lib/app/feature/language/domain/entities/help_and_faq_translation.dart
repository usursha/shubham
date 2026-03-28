import 'package:equatable/equatable.dart';

class HelpAndFaqTranslation extends Equatable {
  final String psId;
  final String mtdUptime;
  final String dateRange;
  final String atmStatus;
  final String advanceSearch;

  const HelpAndFaqTranslation({
    required this.psId,
    required this.mtdUptime,
    required this.dateRange,
    required this.atmStatus,
    required this.advanceSearch,
  });

  @override
  List<Object?> get props => [
        psId,
        mtdUptime,
        dateRange,
        atmStatus,
        advanceSearch,
      ];
}
