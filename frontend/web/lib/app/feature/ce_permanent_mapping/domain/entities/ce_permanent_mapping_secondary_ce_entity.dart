import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_secondary_ce_response_model.dart';

class CePermanentMappingSecondaryCeEntity extends Equatable {
  final List<CePermanentMappingSecondaryCeResponseModel> secondaryCEs;

  const CePermanentMappingSecondaryCeEntity({required this.secondaryCEs});

  @override
  List<Object?> get props => [
        secondaryCEs,
      ];
}
