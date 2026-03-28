part of 'ce_permanent_mapping_bloc.dart';

sealed class CePermanentMappingEvent extends Equatable {
  const CePermanentMappingEvent();

  @override
  List<Object?> get props => [];
}

class LoadExitedCeMappingListEvent extends CePermanentMappingEvent {
  const LoadExitedCeMappingListEvent();
}

class LoadPrimaryCeDetailsEvent extends CePermanentMappingEvent {
  final String userId;
  const LoadPrimaryCeDetailsEvent({required this.userId});
}

class LoadSecondaryCeListEvent extends CePermanentMappingEvent {
  final String userId;
  final dynamic atmId;

  const LoadSecondaryCeListEvent({required this.userId, required this.atmId});
}

class LoadCePermanentMappingDataEvent extends CePermanentMappingEvent {
  final String userId;
  const LoadCePermanentMappingDataEvent({required this.userId});
}

class LoadCePermanentMappingFilterEvent extends CePermanentMappingEvent {
  final String userId;
  const LoadCePermanentMappingFilterEvent({required this.userId});
}

class FilterTableDataEvent extends CePermanentMappingEvent {
  final int pageNumber;
  const FilterTableDataEvent({required this.pageNumber});
}

class FilterBankClickEvent extends CePermanentMappingEvent {
  final CePermanentMappingFilterBank model;
  const FilterBankClickEvent({required this.model});
}

class FilterCityClickEvent extends CePermanentMappingEvent {
  final CePermanentMappingFilterCity model;
  const FilterCityClickEvent({required this.model});
}

class CePermanentMappingFilterTabEvent extends CePermanentMappingEvent {
  final int selectedTab;
  const CePermanentMappingFilterTabEvent({required this.selectedTab});
}

class CePermanentMappingFilterApplyEvent extends CePermanentMappingEvent {
  final String searchTerm;
  const CePermanentMappingFilterApplyEvent({required this.searchTerm});
}

class CePermanentMappingFilterClearEvent extends CePermanentMappingEvent {
  const CePermanentMappingFilterClearEvent();
}

class CePermanentMappingFilterDefaultValueEvent extends CePermanentMappingEvent {
  const CePermanentMappingFilterDefaultValueEvent();
}

class CePermanentMappingSelectAtmForMappingEvent extends CePermanentMappingEvent {
  final String atmId;
  final String userId;
  const CePermanentMappingSelectAtmForMappingEvent({required this.atmId, required this.userId});
}

class CePermanentMappingAssignCeToATMEvent extends CePermanentMappingEvent {
  final String disc;
  final String userId;
  final String mappedCeId;
  const CePermanentMappingAssignCeToATMEvent({required this.disc, required this.userId, required this.mappedCeId});
}

class CePermanentMappingPreviewEvent extends CePermanentMappingEvent {
  const CePermanentMappingPreviewEvent();
}

class CePermanentMappingSubmitEvent extends CePermanentMappingEvent {
  final BuildContext context;
  final BuildContext popupContext;
  const CePermanentMappingSubmitEvent({required this.context, required this.popupContext});
}

class CePermanentMappingGroupByCeEvent extends CePermanentMappingEvent {
  const CePermanentMappingGroupByCeEvent();
}

class CePermanentMappingResetEvent extends CePermanentMappingEvent {
  final String userId;
  const CePermanentMappingResetEvent({required this.userId});
}
