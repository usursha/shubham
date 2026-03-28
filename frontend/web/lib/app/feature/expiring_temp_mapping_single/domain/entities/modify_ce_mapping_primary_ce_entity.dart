import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_exited_list_response_model.dart';

class ModifyCeMappingPrimaryCeEntity extends Equatable {
  final CePermanentMappingExitedCeListResponseModel primaryCe;

  const ModifyCeMappingPrimaryCeEntity({required this.primaryCe});

  @override
  List<Object?> get props => [
        primaryCe,
      ];
}
