import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_exited_list_response_model.dart';

class CePermanentMappingExitedListEntity extends Equatable {
  final List<CePermanentMappingExitedCeListResponseModel> exitedCeList;

  const CePermanentMappingExitedListEntity({required this.exitedCeList});

  @override
  List<Object?> get props => [
        exitedCeList,
      ];
}
