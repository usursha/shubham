part of 'temporary_auto_mapping_bloc.dart';

class TemporaryAutoMappingState extends Equatable {
  final TemporaryAutoMappingOnLeaveCE? onLeaveCE;
  final TemporaryAutoMappingFilters? filters;
  final List<TemporaryAutoMappingATM>? atms;
  final List<TemporaryAutoMappingATM>? filteredATMs;
  final List<TemporaryAutoMappingCE>? availableCEs;
  final BlocStatus onLeaveCELoadingStatus;
  final BlocStatus filtersLoadingStatus;
  final BlocStatus atmsLoadingStatus;
  final BlocStatus cesLoadingStatus;
  final BlocStatus submitStatus;
  final String? mappingId;
  final String? errorMessage;
  final TemporaryAutoMappingFilterSelections filterSelections;

  const TemporaryAutoMappingState({
    this.onLeaveCE,
    this.filterSelections = const TemporaryAutoMappingFilterSelections(),
    this.filters,
    this.atms,
    this.filteredATMs,
    this.availableCEs,
    this.onLeaveCELoadingStatus = BlocStatus.initial,
    this.filtersLoadingStatus = BlocStatus.initial,
    this.atmsLoadingStatus = BlocStatus.initial,
    this.cesLoadingStatus = BlocStatus.initial,
    this.submitStatus = BlocStatus.initial,
    this.mappingId,
    this.errorMessage,
  });

  TemporaryAutoMappingState copyWith({
    TemporaryAutoMappingOnLeaveCE? onLeaveCE,
    TemporaryAutoMappingFilters? filters,
    List<TemporaryAutoMappingATM>? atms,
    List<TemporaryAutoMappingATM>? filteredATMs,
    List<TemporaryAutoMappingCE>? availableCEs,
    BlocStatus? onLeaveCELoadingStatus,
    BlocStatus? filtersLoadingStatus,
    BlocStatus? atmsLoadingStatus,
    BlocStatus? cesLoadingStatus,
    BlocStatus? submitStatus,
    String? mappingId,
    String? errorMessage,
    TemporaryAutoMappingFilterSelections? filterSelections,
  }) {
    return TemporaryAutoMappingState(
      onLeaveCE: onLeaveCE ?? this.onLeaveCE,
      filters: filters ?? this.filters,
      atms: atms ?? this.atms,
      filteredATMs: filteredATMs ?? this.filteredATMs,
      availableCEs: availableCEs ?? this.availableCEs,
      onLeaveCELoadingStatus: onLeaveCELoadingStatus ?? this.onLeaveCELoadingStatus,
      filtersLoadingStatus: filtersLoadingStatus ?? this.filtersLoadingStatus,
      atmsLoadingStatus: atmsLoadingStatus ?? this.atmsLoadingStatus,
      cesLoadingStatus: cesLoadingStatus ?? this.cesLoadingStatus,
      submitStatus: submitStatus ?? this.submitStatus,
      mappingId: mappingId ?? this.mappingId,
      errorMessage: errorMessage,
      filterSelections: filterSelections ?? this.filterSelections,
    );
  }

  @override
  List<Object?> get props => [
        onLeaveCE,
        filters,
        atms,
        availableCEs,
        filteredATMs,
        onLeaveCELoadingStatus,
        filtersLoadingStatus,
        atmsLoadingStatus,
        cesLoadingStatus,
        submitStatus,
        mappingId,
        errorMessage,
        filterSelections,
      ];

  int get mappedATMCount => atms?.where((atm) => atm.status).length ?? 0;

  int get totalATMCount => atms?.length ?? 0;

  int get remainingATMCount => totalATMCount - mappedATMCount;
}
