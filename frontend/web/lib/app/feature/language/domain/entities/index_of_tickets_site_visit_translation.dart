import 'package:equatable/equatable.dart';

class IndexOfTicketsSiteVisitTranslation extends Equatable {
  final String ticketAging;
  final String atmid;
  final String ticketDateWise;
  final String category;
  final String status;
  final String address;
  final String filterSort;
  final String subCallType;
  final String remark;
  final String latestEta;
  final String subcalltype;
  final String applyAndClearOption;
  final String owner;
  final String ceName;
  final String vendor;
  final String ticketType;
  final String ticketNumberOpenDownTime;

  const IndexOfTicketsSiteVisitTranslation({
    required this.ticketAging,
    required this.atmid,
    required this.ticketDateWise,
    required this.category,
    required this.status,
    required this.address,
    required this.filterSort,
    required this.subCallType,
    required this.remark,
    required this.latestEta,
    required this.subcalltype,
    required this.applyAndClearOption,
    required this.owner,
    required this.ceName,
    required this.vendor,
    required this.ticketType,
    required this.ticketNumberOpenDownTime,
  });

  @override
  List<Object?> get props => [
        ticketAging,
        atmid,
        ticketDateWise,
        category,
        status,
        address,
        filterSort,
        subCallType,
        remark,
        latestEta,
        subcalltype,
        applyAndClearOption,
        owner,
        ceName,
        vendor,
        ticketType,
        ticketNumberOpenDownTime,
      ];
}
