import 'package:equatable/equatable.dart';

class IndexOfTicketsDownTicketTranslation extends Equatable {
  final String week;
  final String targetMtdLastUpdated;
  final String currentProgress;
  final String bankAllBanksDropDown;
  final String months;

  const IndexOfTicketsDownTicketTranslation({
    required this.week,
    required this.targetMtdLastUpdated,
    required this.currentProgress,
    required this.bankAllBanksDropDown,
    required this.months,
  });

  @override
  List<Object?> get props => [
        week,
        targetMtdLastUpdated,
        currentProgress,
        bankAllBanksDropDown,
        months,
      ];
}
