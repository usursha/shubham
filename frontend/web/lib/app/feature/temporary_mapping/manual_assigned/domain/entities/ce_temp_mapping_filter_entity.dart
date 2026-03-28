import 'package:equatable/equatable.dart';

import '../../../../ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';

class CeTempMappingFilterEntity extends Equatable {
  final List<CePermanentMappingFilterBank> bankList;
  final List<CePermanentMappingFilterCity> cityList;

  const CeTempMappingFilterEntity({required this.bankList, required this.cityList});

  @override
  List<Object?> get props => [
    bankList,
    cityList,
  ];
}