import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';

class CeMappingState extends Equatable {
  final BlocStatus exitedCeStatus;
  final BlocStatus mappingCeStatus;
  final BlocStatus atmsStatus;
  final BlocStatus submitStatus;
  final String errorMsg;
  final CeListEntity? exitedCEListEntity;
  final CeListEntity? mappingCEListEntity;
  final SubmitCeMappingEntity? submitCeMappingEntity;
  final AtmListEntity? atmListEntity;
  final String? selectedExitedCe;
  final String? selectedMappingCe;
  final bool isSubmitEnable;
  final List<String> selectedAtmList;

  const CeMappingState({
    this.exitedCeStatus = BlocStatus.initial,
    this.mappingCeStatus = BlocStatus.initial,
    this.atmsStatus = BlocStatus.initial,
    this.submitStatus = BlocStatus.initial,
    this.errorMsg = '',
    this.exitedCEListEntity,
    this.mappingCEListEntity,
    this.submitCeMappingEntity,
    this.atmListEntity,
    this.selectedExitedCe,
    this.selectedMappingCe,
    this.isSubmitEnable = false,
    this.selectedAtmList = const [],
  });

  @override
  List<Object?> get props => [
        exitedCEListEntity,
        mappingCEListEntity,
        submitCeMappingEntity,
        atmListEntity,
        errorMsg,
        exitedCeStatus,
        mappingCeStatus,
        atmsStatus,
        submitStatus,
        selectedExitedCe,
        selectedMappingCe,
        isSubmitEnable,
        selectedAtmList
      ];

  CeMappingState copyWith({
    BlocStatus? exitedCeStatus,
    BlocStatus? mappingCeStatus,
    BlocStatus? atmsStatus,
    BlocStatus? submitStatus,
    String? errorMsg,
    CeListEntity? exitedCEListEntity,
    CeListEntity? mappingCEListEntity,
    SubmitCeMappingEntity? submitCeMappingEntity,
    AtmListEntity? atmListEntity,
    String? selectedExitedCe,
    String? selectedMappingCe,
    bool? isSubmitEnable,
    List<String>? selectedAtmList,
  }) {
    return CeMappingState(
      exitedCEListEntity: exitedCEListEntity ?? this.exitedCEListEntity,
      mappingCEListEntity: mappingCEListEntity ?? this.mappingCEListEntity,
      submitCeMappingEntity:
          submitCeMappingEntity ?? this.submitCeMappingEntity,
      atmListEntity: atmListEntity ?? this.atmListEntity,
      exitedCeStatus: exitedCeStatus ?? this.exitedCeStatus,
      mappingCeStatus: mappingCeStatus ?? this.mappingCeStatus,
      atmsStatus: atmsStatus ?? this.atmsStatus,
      submitStatus: submitStatus ?? this.submitStatus,
      errorMsg: errorMsg ?? this.errorMsg,
      selectedExitedCe: selectedExitedCe ?? this.selectedExitedCe,
      selectedMappingCe: selectedMappingCe ?? this.selectedMappingCe,
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
      selectedAtmList: selectedAtmList ?? this.selectedAtmList,
    );
  }
}
