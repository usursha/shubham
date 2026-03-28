import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/ce_temp_mapping/domain/entities/ce_mapping_details_entity.dart';

class CeTempMappingState extends Equatable {
  final BlocStatus? ceMappingDetailsStatus;
  final CeMappingDetailsEntity? ceMappingDetailsEntity;
  final String? selectedItem;
  final int selectedIndex;
  final String errorMsg;

  const CeTempMappingState({this.ceMappingDetailsStatus = BlocStatus.initial
    , this.ceMappingDetailsEntity, this.selectedItem, this.selectedIndex = -1, this.errorMsg = ""});

  @override
  List<Object?> get props => [ceMappingDetailsStatus, ceMappingDetailsEntity, selectedItem,selectedIndex, errorMsg];

  CeTempMappingState copyWith(
      {BlocStatus? ceMappingDetailsStatus, CeMappingDetailsEntity? ceMappingDetailsEntity,int? selectedIndex, String? selectedItem, String? errorMsg}) {
    return CeTempMappingState(
        ceMappingDetailsStatus: ceMappingDetailsStatus ?? this.ceMappingDetailsStatus,
        ceMappingDetailsEntity: ceMappingDetailsEntity ?? this.ceMappingDetailsEntity,
        selectedItem: selectedItem ?? this.selectedItem,
        selectedIndex: selectedIndex ?? this.selectedIndex,
        errorMsg: errorMsg ?? this.errorMsg);
  }
}
