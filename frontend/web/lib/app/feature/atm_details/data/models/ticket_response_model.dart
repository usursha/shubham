import 'dart:convert';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/num_converter.dart';

import '../../domain/entities/ticket_response.dart';

part 'ticket_response_model.g.dart';

// --- JSON Helpers ---
TicketResponseModel ticketResponseModelFromJson(String str) =>
    TicketResponseModel.fromJson(json.decode(str));

String ticketResponseModelToJson(TicketResponseModel data) =>
    json.encode(data.toJson());

/// ─────────────────────────────────────────────────────────
/// SUPER CLASS (Equatable)

/// MODEL (JsonSerializable)
@JsonSerializable()
class TicketResponseModel extends TicketResponse {
  @override
  final TicketDataWrapperModel data;
  const TicketResponseModel({
    required super.totalRecords,
    required super.currentPage,
    required super.pageSize,
    required super.totalPages,
    required this.data,
  }) : super(data: data);

  factory TicketResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TicketResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketResponseModelToJson(this);
}

/// ─────────────────────────────────────────────────────────
/// SUPER CLASS FOR DATA WRAPPER

/// MODEL FOR DATA WRAPPER
@JsonSerializable()
class TicketDataWrapperModel extends TicketDataWrapper {
  @override
  final List<TicketItemModel> ticketData;
  const TicketDataWrapperModel({
    required super.totalCount,
    required this.ticketData,
  }) : super(ticketData: ticketData);

  factory TicketDataWrapperModel.fromJson(Map<String, dynamic> json) =>
      _$TicketDataWrapperModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketDataWrapperModelToJson(this);
}

/// ─────────────────────────────────────────────────────────
/// SUPER CLASS FOR EACH TICKET ITEM

/// MODEL FOR EACH TICKET ITEM
@JsonSerializable(
    converters: [StringConverter(), IntConverter(), NumConverter()])
class TicketItemModel extends TicketItem {
  const TicketItemModel({
    required super.rno,
    required super.srno,
    required super.customer,
    required super.equipmentId,
    required super.model,
    required super.atmCategory,
    required super.atmClassification,
    required super.callDate,
    required super.createdDate,
    required super.callType,
    required super.subCallType,
    required super.completionDateWithTime,
    required super.downtimeInMins,
    required super.vendor,
    required super.serviceCode,
    required super.diagnosis,
    required super.eventCode,
    required super.helpdeskName,
    required super.lastAllocatedTime,
    required super.lastComment,
    required super.lastActivity,
    required super.status,
    required super.subStatus,
    required super.ro,
    required super.site,
    required super.address,
    required super.city,
    required super.locationName,
    required super.state,
    required super.nextFollowUp,
    required super.etaDateTime,
    required super.owner,
    required super.customerRemark,
    required super.ticketSource,
    required super.formattedDowntime,
    required super.ageingDays,
    required super.atmStatus,
    required super.ceUserId,
    required super.flagStatus,
  });

  factory TicketItemModel.fromJson(Map<String, dynamic> json) =>
      _$TicketItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketItemModelToJson(this);
}
