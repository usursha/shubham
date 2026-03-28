// ticket_summary_filter_model.dart
import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

import '../../domain/entities/ticket_filter.dart';

part 'ticket_filter_model.g.dart';

// Helper methods
TicketSummaryFilterModel ticketSummaryFilterModelFromJson(String str) =>
    TicketSummaryFilterModel.fromJson(json.decode(str));

String ticketSummaryFilterModelToJson(TicketSummaryFilterModel data) =>
    json.encode(data.toJson());

@JsonSerializable()
class TicketSummaryFilterModel extends TicketSummaryFilter {
  @override
  final List<SortOptionModel> sortOptions;
  @override
  final List<CategoryOptionModel> categoryOptions;
  @override
  final List<SubCallTypeOptionModel> subCallTypeOptions;
  @override
  final List<StatusOptionModel> statusOptions;
  @override
  final List<TicketTypeOptionsModel> ticketTypeOptions;
  @override
  final List<TicketAgingHourOptionModel> ticketAgingHourOptions;
  @override
  final List<TicketAgingDayOptionModel> ticketAgingDayOptions;
  @override
  final List<OwnerOptionModel> ownerOptions;
  @override
  final List<VendorOptionModel> vendorOptions;
  @override
  final List<CreationDateOptionModel> creationDateOptions;

  const TicketSummaryFilterModel({
    required this.subCallTypeOptions,
    required this.statusOptions,
    required this.sortOptions,
    required this.categoryOptions,
    required this.ticketTypeOptions,
    required this.ticketAgingHourOptions,
    required this.ticketAgingDayOptions,
    required this.ownerOptions,
    required this.vendorOptions,
    required this.creationDateOptions,
  }) : super(
          sortOptions: sortOptions,
          categoryOptions: categoryOptions,
          subCallTypeOptions: subCallTypeOptions,
          statusOptions: statusOptions,
          ticketTypeOptions: ticketTypeOptions,
          ticketAgingDayOptions: ticketAgingDayOptions,
          ticketAgingHourOptions: ticketAgingHourOptions,
          ownerOptions: ownerOptions,
          vendorOptions: vendorOptions,
          creationDateOptions: creationDateOptions,
        );

  factory TicketSummaryFilterModel.fromJson(Map<String, dynamic> json) =>
      _$TicketSummaryFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketSummaryFilterModelToJson(this);
}

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class SortOptionModel extends SortOption {
  const SortOptionModel({
    required super.sortId,
    required super.sortName,
  });

  factory SortOptionModel.fromJson(Map<String, dynamic> json) =>
      _$SortOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SortOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class TicketTypeOptionsModel extends TicketTypeOptions {
  const TicketTypeOptionsModel({
    required super.ticketTypeId,
    required super.ticketTypeName,
    required super.ticketTypeCount,
  });

  factory TicketTypeOptionsModel.fromJson(Map<String, dynamic> json) =>
      _$TicketTypeOptionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketTypeOptionsModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class CategoryOptionModel extends CategoryOption {
  const CategoryOptionModel({
    required super.categoryId,
    required super.categoryName,
    required super.categoryCount,
  });

  factory CategoryOptionModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class SubCallTypeOptionModel extends SubCallTypeOption {
  const SubCallTypeOptionModel({
    required super.subCallTypeId,
    required super.subCallTypeName,
    required super.subCallTypeCount,
  });

  factory SubCallTypeOptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubCallTypeOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$SubCallTypeOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class StatusOptionModel extends StatusOption {
  const StatusOptionModel({
    required super.statusId,
    required super.statusName,
    required super.statusCount,
  });

  factory StatusOptionModel.fromJson(Map<String, dynamic> json) =>
      _$StatusOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatusOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class TicketAgingHourOptionModel extends TicketAgingHourOption {
  const TicketAgingHourOptionModel({
    required super.ticketAgingHrId,
    required super.ticketAgingHrName,
    required super.ticketAgingHrCount,
  });

  factory TicketAgingHourOptionModel.fromJson(Map<String, dynamic> json) =>
      _$TicketAgingHourOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketAgingHourOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class TicketAgingDayOptionModel extends TicketAgingDayOption {
  const TicketAgingDayOptionModel({
    required super.ticketAgingDaysId,
    required super.ticketAgingDaysName,
    required super.ticketAgingDaysCount,
  });

  factory TicketAgingDayOptionModel.fromJson(Map<String, dynamic> json) =>
      _$TicketAgingDayOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketAgingDayOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class OwnerOptionModel extends OwnerOption {
  const OwnerOptionModel({
    required super.ownerId,
    required super.ownerName,
    required super.ownerCount,
  });

  factory OwnerOptionModel.fromJson(Map<String, dynamic> json) =>
      _$OwnerOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$OwnerOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class VendorOptionModel extends VendorOption {
  const VendorOptionModel({
    required super.vendorId,
    required super.vendorName,
    required super.vendorCount,
  });

  factory VendorOptionModel.fromJson(Map<String, dynamic> json) =>
      _$VendorOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$VendorOptionModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class CreationDateOptionModel extends CreationDateOption {
  const CreationDateOptionModel({
    required super.creationDateId,
    required super.creationDateName,
    required super.creationDateCount,
  });

  factory CreationDateOptionModel.fromJson(Map<String, dynamic> json) =>
      _$CreationDateOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreationDateOptionModelToJson(this);
}
