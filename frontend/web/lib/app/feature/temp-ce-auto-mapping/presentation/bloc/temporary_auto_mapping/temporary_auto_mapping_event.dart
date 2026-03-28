part of 'temporary_auto_mapping_bloc.dart';

abstract class TemporaryAutoMappingEvent extends Equatable {
  const TemporaryAutoMappingEvent();

  @override
  List<Object?> get props => [];
}

class GetOnLeaveCEDetailsEvent extends TemporaryAutoMappingEvent {
  final UseCaseRequestModel requestModel;

  const GetOnLeaveCEDetailsEvent({required this.requestModel});

  @override
  List<Object?> get props => [requestModel];
}

class GetFiltersEvent extends TemporaryAutoMappingEvent {
  final UseCaseRequestModel requestModel;

  const GetFiltersEvent({required this.requestModel});

  @override
  List<Object?> get props => [requestModel];
}

class GetATMsEvent extends TemporaryAutoMappingEvent {
  final UseCaseRequestModel requestModel;

  const GetATMsEvent({required this.requestModel});

  @override
  List<Object?> get props => [requestModel];
}

class GetFilteredAndPaginatedATMsEvent extends TemporaryAutoMappingEvent {
  const GetFilteredAndPaginatedATMsEvent();

  @override
  List<Object?> get props => [];
}

class GetCEsEvent extends TemporaryAutoMappingEvent {
  final String userId;

  const GetCEsEvent({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class SubmitCEMappingEvent extends TemporaryAutoMappingEvent {
  final UseCaseRequestModel requestModel;

  const SubmitCEMappingEvent({required this.requestModel});

  @override
  List<Object?> get props => [requestModel];
}

class UpdateSelectedFiltersEvent extends TemporaryAutoMappingEvent {
  final TemporaryAutoMappingFilterSelections filterSelections;

  const UpdateSelectedFiltersEvent({
    required this.filterSelections,
  });

  @override
  List<Object?> get props => [filterSelections];
}

class UpdateTemporaryAutoMappingCESortOption extends TemporaryAutoMappingEvent {
  final DropdownItemWithCountModel value;

  const UpdateTemporaryAutoMappingCESortOption({
    required this.value,
  });

  @override
  List<Object?> get props => [value];
}

class UpdateTemporaryAutoMappingCEATMSelection extends TemporaryAutoMappingEvent {
  final TemporaryAutoMappingATM value;

  const UpdateTemporaryAutoMappingCEATMSelection({
    required this.value,
  });

  @override
  List<Object?> get props => [value];
}

class ResetMappingEvent extends TemporaryAutoMappingEvent {
  const ResetMappingEvent();
}

class UpdateCEListAfterMappingEvent extends TemporaryAutoMappingEvent {
  final String userName;
  final bool status;
  const UpdateCEListAfterMappingEvent({required this.status, required this.userName});

  @override
  List<Object?> get props => [userName, status];
}
