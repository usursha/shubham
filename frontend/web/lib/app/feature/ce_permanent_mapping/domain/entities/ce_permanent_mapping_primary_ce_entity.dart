import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_exited_list_response_model.dart';

class CePermanentMappingPrimaryCeEntity extends Equatable {
  final CePermanentMappingExitedCeListResponseModel primaryCe;

  const CePermanentMappingPrimaryCeEntity({required this.primaryCe});

  @override
  List<Object?> get props => [
        primaryCe,
      ];
}
