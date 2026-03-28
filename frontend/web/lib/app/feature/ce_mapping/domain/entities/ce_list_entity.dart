import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_mapping/data/models/ce_list_response_model.dart';

class CeListEntity extends Equatable {
  final List<CeListResponseModel> ceList;

  const CeListEntity({required this.ceList});

  @override
  List<Object?> get props => [ceList];
}
