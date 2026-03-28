import 'package:equatable/equatable.dart';

class ATMDetailsGalleryTranslation extends Equatable {
  final String owner;
  final String bank;
  final String ticketAging;
  final String mtdTxnPerformance;
  final String grade;
  final String sort;
  final String status;
  final String uptimeTrend;
  final String filter;

  const ATMDetailsGalleryTranslation({
    required this.owner,
    required this.bank,
    required this.ticketAging,
    required this.mtdTxnPerformance,
    required this.grade,
    required this.sort,
    required this.status,
    required this.uptimeTrend,
    required this.filter,
  });

  @override
  List<Object?> get props => [
        owner,
        bank,
        ticketAging,
        mtdTxnPerformance,
        grade,
        sort,
        status,
        uptimeTrend,
        filter,
      ];
}