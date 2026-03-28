import 'package:equatable/equatable.dart';

class DownTicketReportResponse extends Equatable {
  final int totalCounts;
  final List<DownTicketReport> data;

  const DownTicketReportResponse({
    required this.totalCounts,
    required this.data,
  });

  @override
  List<Object?> get props => [totalCounts, data];
}

class DownTicketReport extends Equatable {
  final String atmid;
  final String businesscategory;
  final String? sitetype; // can be null
  final String bank;
  final String status;
  final String ticketnumber;
  final String? downtimeinhrs; // optionally empty string so nullable
  final String? downtimebucket;
  final String vendor;
  final String owner;
  final String? subcalltype;
  final String? customerremark;
  final String cefullname;
  final String cmfullname;
  final String createddatetime;
  final String? ceetadatetime;
  final String ceactiondatetime;

  const DownTicketReport({
    required this.atmid,
    required this.businesscategory,
    this.sitetype,
    required this.bank,
    required this.status,
    required this.ticketnumber,
    this.downtimeinhrs,
    this.downtimebucket,
    required this.vendor,
    required this.owner,
    required this.subcalltype,
    this.customerremark,
    required this.cefullname,
    required this.cmfullname,
    required this.createddatetime,
    this.ceetadatetime,
    required this.ceactiondatetime,
  });

  @override
  List<Object?> get props => [
        atmid,
        businesscategory,
        sitetype,
        bank,
        status,
        ticketnumber,
        downtimeinhrs,
        downtimebucket,
        vendor,
        owner,
        subcalltype,
        customerremark,
        cefullname,
        cmfullname,
        createddatetime,
        ceetadatetime,
        ceactiondatetime,
      ];
}
