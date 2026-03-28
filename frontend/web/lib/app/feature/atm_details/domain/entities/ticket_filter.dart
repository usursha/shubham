import 'package:equatable/equatable.dart';


class TicketSummaryFilter extends Equatable {
  final List<TicketTypeOptions> ticketTypeOptions;
  final List<SortOption> sortOptions;
  final List<CategoryOption> categoryOptions;
  final List<SubCallTypeOption> subCallTypeOptions;
  final List<StatusOption> statusOptions;
  final List<TicketAgingHourOption> ticketAgingHourOptions;
  final List<TicketAgingDayOption> ticketAgingDayOptions;
  final List<OwnerOption> ownerOptions;
  final List<VendorOption> vendorOptions;
  final List<CreationDateOption> creationDateOptions;

  const TicketSummaryFilter({
    this.ticketTypeOptions = const [],
    this.sortOptions = const [],
    this.categoryOptions = const [],
    this.statusOptions = const [],
    this.subCallTypeOptions = const [],
    this.ticketAgingHourOptions = const [],
    this.ticketAgingDayOptions = const [],
    this.ownerOptions = const [],
    this.vendorOptions = const [],
    this.creationDateOptions = const [],
  });

  @override
  List<Object?> get props => [
    ticketTypeOptions,
    sortOptions,
    categoryOptions,
    subCallTypeOptions,
    statusOptions,
    ticketAgingHourOptions,
    ticketAgingDayOptions,
    ownerOptions,
    vendorOptions,
    creationDateOptions,
  ];
}

class SortOption extends Equatable {
  final int sortId;
  final String sortName;

  const SortOption({
    required this.sortId,
    required this.sortName,
  });

  @override
  List<Object?> get props => [sortId, sortName];
}

class TicketTypeOptions extends Equatable {
  final int ticketTypeId;
  final String ticketTypeName;
  final int ticketTypeCount;

  const TicketTypeOptions({
    required this.ticketTypeId,
    required this.ticketTypeName,
    required this.ticketTypeCount,
  });

  @override
  List<Object?> get props => [ticketTypeId, ticketTypeName, ticketTypeCount];
}

class CategoryOption extends Equatable {
  final int categoryId;
  final String categoryName;
  final int categoryCount;

  const CategoryOption({
    required this.categoryId,
    required this.categoryName,
    required this.categoryCount,
  });

  @override
  List<Object?> get props => [categoryId, categoryName, categoryCount];
}

class SubCallTypeOption extends Equatable {
  final int subCallTypeId;
  final String subCallTypeName;
  final int subCallTypeCount;

  const SubCallTypeOption({
    required this.subCallTypeId,
    required this.subCallTypeName,
    required this.subCallTypeCount,
  });

  @override
  List<Object?> get props => [subCallTypeId, subCallTypeName, subCallTypeCount];
}

class StatusOption extends Equatable {
  final int statusId;
  final String statusName;
  final int statusCount;

  const StatusOption({
    required this.statusId,
    required this.statusName,
    required this.statusCount,
  });

  @override
  List<Object?> get props => [statusId, statusName, statusCount];
}

class TicketAgingHourOption extends Equatable {
  final int ticketAgingHrId;
  final String ticketAgingHrName;
  final int ticketAgingHrCount;

  const TicketAgingHourOption({
    required this.ticketAgingHrId,
    required this.ticketAgingHrName,
    required this.ticketAgingHrCount,
  });

  @override
  List<Object?> get props =>
      [ticketAgingHrId, ticketAgingHrName, ticketAgingHrCount];
}

class TicketAgingDayOption extends Equatable {
  final int ticketAgingDaysId;
  final String ticketAgingDaysName;
  final int ticketAgingDaysCount;

  const TicketAgingDayOption({
    required this.ticketAgingDaysId,
    required this.ticketAgingDaysName,
    required this.ticketAgingDaysCount,
  });

  @override
  List<Object?> get props =>
      [ticketAgingDaysId, ticketAgingDaysName, ticketAgingDaysCount];
}




class OwnerOption extends Equatable {
  final int ownerId;
  final String ownerName;
  final int ownerCount;

  const OwnerOption({
    required this.ownerId,
    required this.ownerName,
    required this.ownerCount,
  });

  @override
  List<Object?> get props => [ownerId, ownerName, ownerCount];
}

class VendorOption extends Equatable {
  final int vendorId;
  final String vendorName;
  final int vendorCount;

  const VendorOption({
    required this.vendorId,
    required this.vendorName,
    required this.vendorCount,
  });

  @override
  List<Object?> get props => [vendorId, vendorName, vendorCount];
}



class CreationDateOption extends Equatable {
  final int creationDateId;
  final String creationDateName;
  final int creationDateCount;

  const CreationDateOption({
    required this.creationDateId,
    required this.creationDateName,
    required this.creationDateCount,
  });

  @override
  List<Object?> get props => [creationDateId, creationDateName, creationDateCount];
}



