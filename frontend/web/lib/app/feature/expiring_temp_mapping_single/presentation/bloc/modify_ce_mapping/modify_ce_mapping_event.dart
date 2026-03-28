part of 'modify_ce_mapping_bloc.dart';

sealed class ModifyCeMappingEvent extends Equatable {
  const ModifyCeMappingEvent();

  @override
  List<Object?> get props => [];
}

class LoadModifyCeMappingDataEvent extends ModifyCeMappingEvent {
  final String userId;
  const LoadModifyCeMappingDataEvent({required this.userId});
}

class ModifyCeMappingSelectAtmForMappingEvent extends ModifyCeMappingEvent {
  final String atmId;
  final String userId;
  const ModifyCeMappingSelectAtmForMappingEvent({required this.atmId, required this.userId});
}

class ModifyCeMappingLoadSecondaryCeListEvent extends ModifyCeMappingEvent {
  final String userId;
  final dynamic atmId;

  const ModifyCeMappingLoadSecondaryCeListEvent({required this.userId, required this.atmId});
}

class ModifyCeMappingSubmitEvent extends ModifyCeMappingEvent {
  final BuildContext context;
  final BuildContext popupContext;
  const ModifyCeMappingSubmitEvent({required this.context, required this.popupContext});
}

class ModifyCeMappingAssignCeToATMEvent extends ModifyCeMappingEvent {
  final String disc;
  final String userId;
  final String mappedCeId;
  const ModifyCeMappingAssignCeToATMEvent({required this.disc, required this.userId, required this.mappedCeId});
}

class ModifyFilterTableDataEvent extends ModifyCeMappingEvent {
  final int pageNumber;
  const ModifyFilterTableDataEvent({required this.pageNumber});
}

class ModifyCeMappingGroupByCeEvent extends ModifyCeMappingEvent {
  const ModifyCeMappingGroupByCeEvent();
}

class ModifyCeMappingFilterApplyEvent extends ModifyCeMappingEvent {
  final String searchTerm;
  const ModifyCeMappingFilterApplyEvent({required this.searchTerm});
}

class LoadModifyCeMappingPrimaryCeDetailsEvent extends ModifyCeMappingEvent {
  final String userId;
  const LoadModifyCeMappingPrimaryCeDetailsEvent({required this.userId});
}
