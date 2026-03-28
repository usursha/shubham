// To parse this JSON data, do
//
//   final indexOfAtmListModel = indexOfAtmListModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import 'package:equatable/equatable.dart'; // Added
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'index_of_atm_list_model.g.dart';

IndexOfAtmListModel indexOfAtmListModelFromJson(String str) =>
    IndexOfAtmListModel.fromJson(json.decode(str));

String indexOfAtmListModelToJson(IndexOfAtmListModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class CeDetaillsAtmListModel extends Equatable {
  @JsonKey(name: "record")
  final List<AtmModel> data;
  final int totalRecords;

  const CeDetaillsAtmListModel({
    required this.data,
    required this.totalRecords,
  });

  factory CeDetaillsAtmListModel.fromJson(Map<String, dynamic> json) =>
      _$CeDetaillsAtmListModelFromJson(json);

  Map<String, dynamic> toJson() => _$CeDetaillsAtmListModelToJson(this);

  @override
  List<Object> get props => [data, totalRecords];

  @override
  bool get stringify => true;
}

@JsonSerializable()
class IndexOfAtmListModel extends Equatable {
  @JsonKey(name: "id")
  final dynamic id; // keep dynamic if API varies
  @JsonKey(name: "data")
  final List<AtmModel> data;
  @JsonKey(name: "pagination")
  final Pagination pagination;

  const IndexOfAtmListModel({
    required this.id,
    required this.data,
    required this.pagination,
  });

  factory IndexOfAtmListModel.fromJson(Map<String, dynamic> json) =>
      _$IndexOfAtmListModelFromJson(json);

  Map<String, dynamic> toJson() => _$IndexOfAtmListModelToJson(this);

  @override
  List<Object?> get props => [id, data, pagination];

  @override
  bool get stringify => true;
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class AtmModel extends Equatable {
  @JsonKey(name: "atmId")
  final String atmId;
  @JsonKey(name: "bankName")
  final String bankName;
  @JsonKey(name: "grade")
  final String grade;
  @JsonKey(name: "address")
  final String address;
  @JsonKey(name: "machineStatus")
  final String machineStatus;
  @JsonKey(name: "uptimeStatus")
  final String uptimeStatus;
  @JsonKey(name: "openTickets")
  final int openTickets;
  @JsonKey(name: "transactionTrend")
  final String transactionTrend;
  @JsonKey(name: "mtdPerformance")
  final String mtdPerformance;
  @JsonKey(name: "uptimeTrend")
  final String uptimeTrend;
  @JsonKey(name: "mtdUptime")
  final int mtdUptime;
  @JsonKey(name: "channelExecutive")
  final String channelExecutive;
  @JsonKey(name: "secondaryChannelExecutive")
  final String secondaryChannelExecutive;
  @JsonKey(name: "lastVisitedOn")
  final String lastVisitedOn;
  @JsonKey(name: "totalRecords")
  final dynamic totalRecords; // appears to be per-item in payload; keep dynamic
  @JsonKey(name: "totalPages")
  final dynamic totalPages;

  const AtmModel({
    required this.atmId,
    required this.bankName,
    required this.grade,
    required this.address,
    required this.machineStatus,
    required this.uptimeStatus,
    required this.openTickets,
    required this.transactionTrend,
    required this.mtdPerformance,
    required this.uptimeTrend,
    required this.mtdUptime,
    required this.channelExecutive,
    required this.secondaryChannelExecutive,
    required this.lastVisitedOn,
    required this.totalRecords,
    required this.totalPages,
  });

  factory AtmModel.fromJson(Map<String, dynamic> json) =>
      _$AtmModelFromJson(json);

  Map<String, dynamic> toJson() => _$AtmModelToJson(this);

  @override
  List<Object?> get props => [
        atmId,
        bankName,
        grade,
        address,
        machineStatus,
        uptimeStatus,
        openTickets,
        transactionTrend,
        mtdPerformance,
        uptimeTrend,
        mtdUptime,
        channelExecutive,
        secondaryChannelExecutive,
        lastVisitedOn,
        totalRecords,
        totalPages,
      ];

  @override
  bool get stringify => true;
}

@JsonSerializable(converters: [IntConverter()])
class Pagination extends Equatable {
  @JsonKey(name: "currentPage")
  final int currentPage;
  @JsonKey(name: "pageSize")
  final int pageSize;
  @JsonKey(name: "totalRecords")
  final int totalRecords;
  @JsonKey(name: "totalPages")
  final int totalPages;

  const Pagination({
    required this.currentPage,
    required this.pageSize,
    required this.totalRecords,
    required this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);

  @override
  List<Object> get props => [currentPage, pageSize, totalRecords, totalPages];

  @override
  bool get stringify => true;
}
