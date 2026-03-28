part of 'temp_mapping_bloc_bloc.dart';

@immutable
sealed class TempMappingBlocEvent {
  const TempMappingBlocEvent();
}

class GetFiltersEvent extends TempMappingBlocEvent {
  const GetFiltersEvent();
}

class GetActiveLeavesEvent extends TempMappingBlocEvent {
  const GetActiveLeavesEvent();
}

class GetUpcommingLeavesEvent extends TempMappingBlocEvent {
  const GetUpcommingLeavesEvent();
}

class GetAtmMappingEvent extends TempMappingBlocEvent {
  const GetAtmMappingEvent();
}

class ApplyFilterEvent extends TempMappingBlocEvent {
  final SelectedFilterModel filters;
  final bool isUpcomming;
  const ApplyFilterEvent({required this.filters, required this.isUpcomming});
}

class SearchEvent extends TempMappingBlocEvent {
  final String query;
  final bool isUpcomming;
  const SearchEvent({
    required this.query,
    required this.isUpcomming,
  });
}
