import 'package:equatable/equatable.dart';

abstract class TicketResponse extends Equatable {
  final String totalRecords;
  final String currentPage;
  final String pageSize;
  final String totalPages;
  final TicketDataWrapper data;

  const TicketResponse({
    required this.totalRecords,
    required this.currentPage,
    required this.pageSize,
    required this.totalPages,
    required this.data,
  });

  @override
  List<Object?> get props =>
      [totalRecords, currentPage, pageSize, totalPages, data];
}

abstract class TicketDataWrapper extends Equatable {
  final String totalCount;
  final List<TicketItem> ticketData;

  const TicketDataWrapper({
    required this.totalCount,
    required this.ticketData,
  });

  @override
  List<Object?> get props => [totalCount, ticketData];
}

abstract class TicketItem extends Equatable {
  // final String id;
  final String rno;
  final String srno;
  final String customer;
  final String equipmentId;
  final String model;
  final String atmCategory;
  final String atmClassification;
  final String callDate;
  final String createdDate;
  final String callType;
  final String subCallType;
  final String completionDateWithTime;
  final int downtimeInMins;
  final String vendor;
  final String serviceCode;
  final String diagnosis;
  final String eventCode;
  final String helpdeskName;
  final String lastAllocatedTime;
  final String? lastComment;
  final String? lastActivity;
  final String status;
  final String? subStatus;
  final String ro;
  final String site;
  final String address;
  final String city;
  final String locationName;
  final String state;
  final String? nextFollowUp;
  final String? etaDateTime;
  final String owner;
  final String? customerRemark;
  final String ticketSource;
  final String formattedDowntime;
  final int ageingDays;
  final String atmStatus;
  final String ceUserId;
  final String flagStatus;

  const TicketItem({
    
    required this.rno,
    required this.srno,
    required this.customer,
    required this.equipmentId,
    required this.model,
    required this.atmCategory,
    required this.atmClassification,
    required this.callDate,
    required this.createdDate,
    required this.callType,
    required this.subCallType,
    required this.completionDateWithTime,
    required this.downtimeInMins,
    required this.vendor,
    required this.serviceCode,
    required this.diagnosis,
    required this.eventCode,
    required this.helpdeskName,
    required this.lastAllocatedTime,
    required this.lastComment,
    required this.lastActivity,
    required this.status,
    required this.subStatus,
    required this.ro,
    required this.site,
    required this.address,
    required this.city,
    required this.locationName,
    required this.state,
    required this.nextFollowUp,
    required this.etaDateTime,
    required this.owner,
    required this.customerRemark,
    required this.ticketSource,
    required this.formattedDowntime,
    required this.ageingDays,
    required this.atmStatus,
    required this.ceUserId,
    required this.flagStatus,
  });

  @override
  List<Object?> get props => [
        rno,
        srno,
        customer,
        equipmentId,
        model,
        atmCategory,
        atmClassification,
        callDate,
        createdDate,
        callType,
        subCallType,
        completionDateWithTime,
        downtimeInMins,
        vendor,
        serviceCode,
        diagnosis,
        eventCode,
        helpdeskName,
        lastAllocatedTime,
        lastComment,
        lastActivity,
        status,
        subStatus,
        ro,
        site,
        address,
        city,
        locationName,
        state,
        nextFollowUp,
        etaDateTime,
        owner,
        customerRemark,
        ticketSource,
        formattedDowntime,
        ageingDays,
        atmStatus,
        ceUserId,
        flagStatus,
      ];
}
