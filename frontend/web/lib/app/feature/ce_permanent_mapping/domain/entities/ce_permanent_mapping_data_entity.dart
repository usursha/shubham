import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_data_response_model.dart';

class CePermanentMappingDataEntity extends Equatable {
  final List<CePermanentMappingDataResponseModel> data;

  const CePermanentMappingDataEntity({required this.data});

  @override
  List<Object?> get props => [
        data,
      ];
}
