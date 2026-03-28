// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/filters_model.dart';


class FilterEntity extends Equatable {
  final FiltersModel filtersModel;

  const FilterEntity ({required this.filtersModel});
  

  @override
  List<Object> get props => [filtersModel];
}
