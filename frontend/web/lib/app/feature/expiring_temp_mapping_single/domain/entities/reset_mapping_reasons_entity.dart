// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/reset_mapping_reasons_model.dart';

class ResetMappingReasonsEntity extends Equatable {
  final ResetMappingReasonsModel reasonsModel;

  const ResetMappingReasonsEntity({required this.reasonsModel});

  @override
  List<Object> get props => [reasonsModel];
}
