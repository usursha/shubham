// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketSummaryFilterModel _$TicketSummaryFilterModelFromJson(
        Map<String, dynamic> json) =>
    TicketSummaryFilterModel(
      subCallTypeOptions: (json['subCallTypeOptions'] as List<dynamic>)
          .map(
              (e) => SubCallTypeOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      statusOptions: (json['statusOptions'] as List<dynamic>)
          .map((e) => StatusOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      sortOptions: (json['sortOptions'] as List<dynamic>)
          .map((e) => SortOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      categoryOptions: (json['categoryOptions'] as List<dynamic>)
          .map((e) => CategoryOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ticketTypeOptions: (json['ticketTypeOptions'] as List<dynamic>)
          .map(
              (e) => TicketTypeOptionsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ticketAgingHourOptions: (json['ticketAgingHourOptions'] as List<dynamic>)
          .map((e) =>
              TicketAgingHourOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ticketAgingDayOptions: (json['ticketAgingDayOptions'] as List<dynamic>)
          .map((e) =>
              TicketAgingDayOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      ownerOptions: (json['ownerOptions'] as List<dynamic>)
          .map((e) => OwnerOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      vendorOptions: (json['vendorOptions'] as List<dynamic>)
          .map((e) => VendorOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      creationDateOptions: (json['creationDateOptions'] as List<dynamic>)
          .map((e) =>
              CreationDateOptionModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TicketSummaryFilterModelToJson(
        TicketSummaryFilterModel instance) =>
    <String, dynamic>{
      'sortOptions': instance.sortOptions,
      'categoryOptions': instance.categoryOptions,
      'subCallTypeOptions': instance.subCallTypeOptions,
      'statusOptions': instance.statusOptions,
      'ticketTypeOptions': instance.ticketTypeOptions,
      'ticketAgingHourOptions': instance.ticketAgingHourOptions,
      'ticketAgingDayOptions': instance.ticketAgingDayOptions,
      'ownerOptions': instance.ownerOptions,
      'vendorOptions': instance.vendorOptions,
      'creationDateOptions': instance.creationDateOptions,
    };

SortOptionModel _$SortOptionModelFromJson(Map<String, dynamic> json) =>
    SortOptionModel(
      sortId: const IntConverter().fromJson(json['sortId']),
      sortName: const StringConverter().fromJson(json['sortName']),
    );

Map<String, dynamic> _$SortOptionModelToJson(SortOptionModel instance) =>
    <String, dynamic>{
      'sortId': const IntConverter().toJson(instance.sortId),
      'sortName': const StringConverter().toJson(instance.sortName),
    };

TicketTypeOptionsModel _$TicketTypeOptionsModelFromJson(
        Map<String, dynamic> json) =>
    TicketTypeOptionsModel(
      ticketTypeId: const IntConverter().fromJson(json['ticketTypeId']),
      ticketTypeName: const StringConverter().fromJson(json['ticketTypeName']),
      ticketTypeCount: const IntConverter().fromJson(json['ticketTypeCount']),
    );

Map<String, dynamic> _$TicketTypeOptionsModelToJson(
        TicketTypeOptionsModel instance) =>
    <String, dynamic>{
      'ticketTypeId': const IntConverter().toJson(instance.ticketTypeId),
      'ticketTypeName': const StringConverter().toJson(instance.ticketTypeName),
      'ticketTypeCount': const IntConverter().toJson(instance.ticketTypeCount),
    };

CategoryOptionModel _$CategoryOptionModelFromJson(Map<String, dynamic> json) =>
    CategoryOptionModel(
      categoryId: const IntConverter().fromJson(json['categoryId']),
      categoryName: const StringConverter().fromJson(json['categoryName']),
      categoryCount: const IntConverter().fromJson(json['categoryCount']),
    );

Map<String, dynamic> _$CategoryOptionModelToJson(
        CategoryOptionModel instance) =>
    <String, dynamic>{
      'categoryId': const IntConverter().toJson(instance.categoryId),
      'categoryName': const StringConverter().toJson(instance.categoryName),
      'categoryCount': const IntConverter().toJson(instance.categoryCount),
    };

SubCallTypeOptionModel _$SubCallTypeOptionModelFromJson(
        Map<String, dynamic> json) =>
    SubCallTypeOptionModel(
      subCallTypeId: const IntConverter().fromJson(json['subCallTypeId']),
      subCallTypeName:
          const StringConverter().fromJson(json['subCallTypeName']),
      subCallTypeCount: const IntConverter().fromJson(json['subCallTypeCount']),
    );

Map<String, dynamic> _$SubCallTypeOptionModelToJson(
        SubCallTypeOptionModel instance) =>
    <String, dynamic>{
      'subCallTypeId': const IntConverter().toJson(instance.subCallTypeId),
      'subCallTypeName':
          const StringConverter().toJson(instance.subCallTypeName),
      'subCallTypeCount':
          const IntConverter().toJson(instance.subCallTypeCount),
    };

StatusOptionModel _$StatusOptionModelFromJson(Map<String, dynamic> json) =>
    StatusOptionModel(
      statusId: const IntConverter().fromJson(json['statusId']),
      statusName: const StringConverter().fromJson(json['statusName']),
      statusCount: const IntConverter().fromJson(json['statusCount']),
    );

Map<String, dynamic> _$StatusOptionModelToJson(StatusOptionModel instance) =>
    <String, dynamic>{
      'statusId': const IntConverter().toJson(instance.statusId),
      'statusName': const StringConverter().toJson(instance.statusName),
      'statusCount': const IntConverter().toJson(instance.statusCount),
    };

TicketAgingHourOptionModel _$TicketAgingHourOptionModelFromJson(
        Map<String, dynamic> json) =>
    TicketAgingHourOptionModel(
      ticketAgingHrId: const IntConverter().fromJson(json['ticketAgingHrId']),
      ticketAgingHrName:
          const StringConverter().fromJson(json['ticketAgingHrName']),
      ticketAgingHrCount:
          const IntConverter().fromJson(json['ticketAgingHrCount']),
    );

Map<String, dynamic> _$TicketAgingHourOptionModelToJson(
        TicketAgingHourOptionModel instance) =>
    <String, dynamic>{
      'ticketAgingHrId': const IntConverter().toJson(instance.ticketAgingHrId),
      'ticketAgingHrName':
          const StringConverter().toJson(instance.ticketAgingHrName),
      'ticketAgingHrCount':
          const IntConverter().toJson(instance.ticketAgingHrCount),
    };

TicketAgingDayOptionModel _$TicketAgingDayOptionModelFromJson(
        Map<String, dynamic> json) =>
    TicketAgingDayOptionModel(
      ticketAgingDaysId:
          const IntConverter().fromJson(json['ticketAgingDaysId']),
      ticketAgingDaysName:
          const StringConverter().fromJson(json['ticketAgingDaysName']),
      ticketAgingDaysCount:
          const IntConverter().fromJson(json['ticketAgingDaysCount']),
    );

Map<String, dynamic> _$TicketAgingDayOptionModelToJson(
        TicketAgingDayOptionModel instance) =>
    <String, dynamic>{
      'ticketAgingDaysId':
          const IntConverter().toJson(instance.ticketAgingDaysId),
      'ticketAgingDaysName':
          const StringConverter().toJson(instance.ticketAgingDaysName),
      'ticketAgingDaysCount':
          const IntConverter().toJson(instance.ticketAgingDaysCount),
    };

OwnerOptionModel _$OwnerOptionModelFromJson(Map<String, dynamic> json) =>
    OwnerOptionModel(
      ownerId: const IntConverter().fromJson(json['ownerId']),
      ownerName: const StringConverter().fromJson(json['ownerName']),
      ownerCount: const IntConverter().fromJson(json['ownerCount']),
    );

Map<String, dynamic> _$OwnerOptionModelToJson(OwnerOptionModel instance) =>
    <String, dynamic>{
      'ownerId': const IntConverter().toJson(instance.ownerId),
      'ownerName': const StringConverter().toJson(instance.ownerName),
      'ownerCount': const IntConverter().toJson(instance.ownerCount),
    };

VendorOptionModel _$VendorOptionModelFromJson(Map<String, dynamic> json) =>
    VendorOptionModel(
      vendorId: const IntConverter().fromJson(json['vendorId']),
      vendorName: const StringConverter().fromJson(json['vendorName']),
      vendorCount: const IntConverter().fromJson(json['vendorCount']),
    );

Map<String, dynamic> _$VendorOptionModelToJson(VendorOptionModel instance) =>
    <String, dynamic>{
      'vendorId': const IntConverter().toJson(instance.vendorId),
      'vendorName': const StringConverter().toJson(instance.vendorName),
      'vendorCount': const IntConverter().toJson(instance.vendorCount),
    };

CreationDateOptionModel _$CreationDateOptionModelFromJson(
        Map<String, dynamic> json) =>
    CreationDateOptionModel(
      creationDateId: const IntConverter().fromJson(json['creationDateId']),
      creationDateName:
          const StringConverter().fromJson(json['creationDateName']),
      creationDateCount:
          const IntConverter().fromJson(json['creationDateCount']),
    );

Map<String, dynamic> _$CreationDateOptionModelToJson(
        CreationDateOptionModel instance) =>
    <String, dynamic>{
      'creationDateId': const IntConverter().toJson(instance.creationDateId),
      'creationDateName':
          const StringConverter().toJson(instance.creationDateName),
      'creationDateCount':
          const IntConverter().toJson(instance.creationDateCount),
    };
