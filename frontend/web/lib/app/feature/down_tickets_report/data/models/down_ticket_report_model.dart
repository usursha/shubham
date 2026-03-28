

import 'package:ops360/app/feature/down_tickets_report/domain/entities/down_ticket_report.dart';

class DownTicketReportResponseModel extends DownTicketReportResponse {
  const DownTicketReportResponseModel({
    required super.totalCounts,
    required super.data,
  });

  factory DownTicketReportResponseModel.fromJson(Map<String, dynamic> json) {
    return DownTicketReportResponseModel(
      totalCounts: json['totalCounts'] as int,
      data: (json['data'] as List)
          .map((e) => DownTicketReportModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class DownTicketReportModel extends DownTicketReport {
  const DownTicketReportModel({
    required super.atmid,
    required super.businesscategory,
    super.sitetype,
    required super.bank,
    required super.status,
    required super.ticketnumber,
    super.downtimeinhrs,
    super.downtimebucket,
    required super.vendor,
    required super.owner,
    required super.subcalltype,
    super.customerremark,
    required super.cefullname,
    required super.cmfullname,
    required super.createddatetime,
    super.ceetadatetime,
    required super.ceactiondatetime,
  });

  factory DownTicketReportModel.fromJson(Map<String, dynamic> json) {
    return DownTicketReportModel(
      atmid: json['atmid'] as String,
      businesscategory: json['businesscategory'] as String,
      sitetype: json['sitetype'] == null ? null : json['sitetype'] as String,
      bank: json['bank'] as String,
      status: json['status'] as String,
      ticketnumber: json['ticketnumber'] as String,
      downtimeinhrs:
          json['downtimeinhrs'] == "" ? null : json['downtimeinhrs'] as String?,
      downtimebucket: json['downtimebucket'] == ""
          ? null
          : json['downtimebucket'] as String?,
      vendor: json['vendor'] as String,
      owner: json['owner'] as String,
      subcalltype: json['subcalltype'] as String?,
      customerremark: json['customerremark'] == null
          ? null
          : json['customerremark'] as String?,
      cefullname: json['cefullname'] as String,
      cmfullname: json['cmfullname'] as String,
      createddatetime: json['createddatetime'] as String,
      ceetadatetime: json['ceetadatetime'] == null
          ? null
          : json['ceetadatetime'] as String?,
      ceactiondatetime: json['ceactiondatetime'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'atmid': atmid,
        'businesscategory': businesscategory,
        'sitetype': sitetype,
        'bank': bank,
        'status': status,
        'ticketnumber': ticketnumber,
        'downtimeinhrs': downtimeinhrs ?? "",
        'downtimebucket': downtimebucket ?? "",
        'vendor': vendor,
        'owner': owner,
        'subcalltype': subcalltype,
        'customerremark': customerremark,
        'cefullname': cefullname,
        'cmfullname': cmfullname,
        'createddatetime': createddatetime,
        'ceetadatetime': ceetadatetime,
        'ceactiondatetime': ceactiondatetime,
      };

  DownTicketReportModel copyWith({
    String? atmid,
    String? businesscategory,
    String? sitetype,
    String? bank,
    String? status,
    String? ticketnumber,
    String? downtimeinhrs,
    String? downtimebucket,
    String? vendor,
    String? owner,
    String? subcalltype,
    String? customerremark,
    String? cefullname,
    String? cmfullname,
    String? createddatetime,
    String? ceetadatetime,
    String? ceactiondatetime,
  }) {
    return DownTicketReportModel(
      atmid: atmid ?? this.atmid,
      businesscategory: businesscategory ?? this.businesscategory,
      sitetype: sitetype ?? this.sitetype,
      bank: bank ?? this.bank,
      status: status ?? this.status,
      ticketnumber: ticketnumber ?? this.ticketnumber,
      downtimeinhrs: downtimeinhrs ?? this.downtimeinhrs,
      downtimebucket: downtimebucket ?? this.downtimebucket,
      vendor: vendor ?? this.vendor,
      owner: owner ?? this.owner,
      subcalltype: subcalltype ?? this.subcalltype,
      customerremark: customerremark ?? this.customerremark,
      cefullname: cefullname ?? this.cefullname,
      cmfullname: cmfullname ?? this.cmfullname,
      createddatetime: createddatetime ?? this.createddatetime,
      ceetadatetime: ceetadatetime ?? this.ceetadatetime,
      ceactiondatetime: ceactiondatetime ?? this.ceactiondatetime,
    );
  }
}
