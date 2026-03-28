import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_mapping_atm_list_response_model.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/submit_ce_mapping_response_model.dart';

class SubmitCeMappingEntity extends Equatable {
  final List<SubmitCeMappingResponseModel> data;

  const SubmitCeMappingEntity({required this.data});

  @override
  List<Object?> get props => [data];
}
