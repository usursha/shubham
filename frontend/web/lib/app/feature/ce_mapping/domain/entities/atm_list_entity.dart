import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_mapping_atm_list_response_model.dart';

class AtmListEntity extends Equatable {
  final List<CeMappingAtmListResponseModel> atmList;

  const AtmListEntity({required this.atmList});

  @override
  List<Object?> get props => [atmList];
}
