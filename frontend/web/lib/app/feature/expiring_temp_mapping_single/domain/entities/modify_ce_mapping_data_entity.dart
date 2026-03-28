import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/modify_ce_mapping_data_response_model.dart';

class ModifyCeMappingDataEntity extends Equatable {
  final List<ModifyCeMappingDataResponseModel> data;

  const ModifyCeMappingDataEntity({required this.data});

  @override
  List<Object?> get props => [
        data,
      ];
}
