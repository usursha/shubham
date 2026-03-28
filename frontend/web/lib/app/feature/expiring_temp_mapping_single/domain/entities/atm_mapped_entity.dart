// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/atm_mapped_model.dart';


class AtmMappedEntity extends Equatable {
  final AtmMappedModel atmMappedModel;

  const AtmMappedEntity ({required this.atmMappedModel});
  

  @override
  List<Object> get props => [atmMappedModel];
}
