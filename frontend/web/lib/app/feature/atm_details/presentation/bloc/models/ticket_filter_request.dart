import 'package:equatable/equatable.dart';

class TicketFilterRequest extends Equatable {
  final String pageSize;
  final String pageNumber;
  final String? searchText; // srno, bank, atmId search
  final String? atmId;
  final String? sort;
  final List<String>? category; // ✅ now list of strings
  final List<String>? owner;
  final List<String>? subCallType;
  final List<String>? status;
  final List<String>? vendor;
  final String? ticketAgingHr;
  final String? ticketAgingHrFrom;
  final String? ticketAgingHrTo;
  final String? ticketAgingDay;
  final String? ticketAgingDayStart;
  final String? ticketAgingDayEnd;
  final String? creationDate;
  final String? creationDateFrom;
  final String? creationDateTo;

  const TicketFilterRequest({
    required this.pageSize,
    required this.pageNumber,
    this.searchText,
    this.atmId,
    this.sort,
    this.category,
    this.owner,
    this.subCallType,
    this.status,
    this.vendor,
    this.ticketAgingHr,
    this.ticketAgingHrFrom,
    this.ticketAgingHrTo,
    this.ticketAgingDay,
    this.ticketAgingDayStart,
    this.ticketAgingDayEnd,
    this.creationDate,
    this.creationDateFrom,
    this.creationDateTo,
  });

  /// Converts request object to JSON, joining list values into `;` strings
  Map<String, dynamic> toJson() {
    return {
      "pageSize": pageSize,
      "pageNumber": pageNumber,
      "searchText": searchText,
      "atmId": atmId,
      "sort": sort,
      "category": _joinList(category), // ✅ handled as list
      "owner": _joinList(owner),
      "subCallType": _joinList(subCallType),
      "status": _joinList(status),
      "vendor": _joinList(vendor),
      "ticketAgingHr": ticketAgingHr,
      "ticketAgingHrFrom": ticketAgingHrFrom,
      "ticketAgingHrTo": ticketAgingHrTo,
      "ticketAgingDay": ticketAgingDay,
      "ticketAgingDayStart": ticketAgingDayStart,
      "ticketAgingDayEnd": ticketAgingDayEnd,
      "creationDate": creationDate,
      "creationDateFrom": creationDateFrom,
      "creationDateTo": creationDateTo,
    };
  }

  /// Helper to join list values into `;` separated string or return null.
  String? _joinList(List<String>? list) {
    if (list == null || list.isEmpty) return null;
    return list.join(";");
  }

  @override
  List<Object?> get props => [
        pageSize,
        pageNumber,
        searchText,
        atmId,
        sort,
        category,
        owner,
        subCallType,
        status,
        vendor,
        ticketAgingHr,
        ticketAgingHrFrom,
        ticketAgingHrTo,
        ticketAgingDay,
        ticketAgingDayStart,
        ticketAgingDayEnd,
        creationDate,
        creationDateFrom,
        creationDateTo,
      ];
}
