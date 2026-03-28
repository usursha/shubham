import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/data/models/ce_permanent_mapping_filter_response_model.dart';

class CePermanentMappingFilterEntity extends Equatable {
  final List<CePermanentMappingFilterBank> bankList;
  final List<CePermanentMappingFilterCity> cityList;

  const CePermanentMappingFilterEntity({required this.bankList, required this.cityList});

  @override
  List<Object?> get props => [
        bankList,
        cityList,
      ];
}
