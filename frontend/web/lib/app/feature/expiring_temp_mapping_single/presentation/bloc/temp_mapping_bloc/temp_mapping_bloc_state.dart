// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'temp_mapping_bloc_bloc.dart';

class TempMappingState {
  final BlocStatus filtersStatus;
  final BlocStatus activeLeavesStatus;
  final BlocStatus upcommingLeavesStatus;
  final BlocStatus mappedAtmStatus;
  final FilterEntity? filterEntity;
  final ActiveLeaveEntity? activeLeaveEntity;
  final UpcomingLeaveEntity? upcommingLeaveEntity;
  final AtmMappedEntity? atmMappedEntity;
  final SelectedFilterModel? selectedFilterModelUpcoming;
  final SelectedFilterModel? selectedFilterModelActive;
  final List<UpcomingLeave> filteredUpcommingLeaves;
  final List<ActiveLeave> filteredActiveLeaves;
  const TempMappingState({
    this.filtersStatus = BlocStatus.initial,
    this.activeLeavesStatus = BlocStatus.initial,
    this.upcommingLeavesStatus = BlocStatus.initial,
    this.mappedAtmStatus = BlocStatus.initial,
    this.activeLeaveEntity,
    this.atmMappedEntity,
    this.filterEntity,
    this.upcommingLeaveEntity,
    this.selectedFilterModelUpcoming,
    this.selectedFilterModelActive,
    this.filteredActiveLeaves = const [],
    this.filteredUpcommingLeaves = const [],
  });

  TempMappingState copyWith({
    BlocStatus? filtersStatus,
    BlocStatus? activeLeavesStatus,
    BlocStatus? upcommingLeavesStatus,
    BlocStatus? mappedAtmStatus,
    FilterEntity? filterEntity,
    ActiveLeaveEntity? activeLeaveEntity,
    UpcomingLeaveEntity? upcommingLeaveEntity,
    AtmMappedEntity? atmMappedEntity,
    SelectedFilterModel? selectedFilterModelUpcoming,
    SelectedFilterModel? selectedFilterModelActive,
    List<UpcomingLeave>? filteredUpcommingLeaves,
    List<ActiveLeave>? filteredActiveLeaves,
  }) {
    return TempMappingState(
      filtersStatus: filtersStatus ?? this.filtersStatus,
      activeLeavesStatus: activeLeavesStatus ?? this.activeLeavesStatus,
      upcommingLeavesStatus: upcommingLeavesStatus ?? this.upcommingLeavesStatus,
      mappedAtmStatus: mappedAtmStatus ?? this.mappedAtmStatus,
      filterEntity: filterEntity ?? this.filterEntity,
      activeLeaveEntity: activeLeaveEntity ?? this.activeLeaveEntity,
      upcommingLeaveEntity: upcommingLeaveEntity ?? this.upcommingLeaveEntity,
      atmMappedEntity: atmMappedEntity ?? this.atmMappedEntity,
      selectedFilterModelUpcoming: selectedFilterModelUpcoming ?? this.selectedFilterModelUpcoming,
      selectedFilterModelActive: selectedFilterModelActive ?? this.selectedFilterModelActive,
      filteredUpcommingLeaves: filteredUpcommingLeaves ?? this.filteredUpcommingLeaves,
      filteredActiveLeaves: filteredActiveLeaves ?? this.filteredActiveLeaves,
    );
  }
}
