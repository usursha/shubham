// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'reset_mapping_bloc.dart';

class ResetMappingState {
  final ResetMappingReasonsEntity? resetMappingReasonsEntity;
  final BlocStatus reasonsStatus;
  final BlocStatus extendMappingStatus;
  final BlocStatus resetMappingStatus;
  final List<ActiveLeave> selectedCEs;
  final String? selectedReason;
  ResetMappingState({
    this.resetMappingReasonsEntity,
    this.reasonsStatus = BlocStatus.initial,
    this.extendMappingStatus = BlocStatus.initial,
    this.resetMappingStatus = BlocStatus.initial,
    this.selectedCEs = const [],
    this.selectedReason,
  });

  ResetMappingState copyWith({
    ResetMappingReasonsEntity? resetMappingReasonsEntity,
    BlocStatus? reasonsStatus,
    BlocStatus? extendMappingStatus,
    BlocStatus? resetMappingStatus,
    List<ActiveLeave>? selectedCEs,
    String? selectedReason,
  }) {
    return ResetMappingState(
      resetMappingReasonsEntity: resetMappingReasonsEntity ?? this.resetMappingReasonsEntity,
      reasonsStatus: reasonsStatus ?? this.reasonsStatus,
      extendMappingStatus: extendMappingStatus ?? this.extendMappingStatus,
      resetMappingStatus: resetMappingStatus ?? this.resetMappingStatus,
      selectedCEs: selectedCEs ?? this.selectedCEs,
      selectedReason: selectedReason ?? this.selectedReason,
    );
  }
}
