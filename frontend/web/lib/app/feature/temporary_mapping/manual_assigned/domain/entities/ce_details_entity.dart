import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_details/data/model/ce_details_response.dart';
import 'package:ops360/app/feature/ce_temp_mapping/data/models/ce_mapping_details_response.dart';

class CeTempDetailsEntity extends Equatable{
  List<CeTempMappingDetailsResponseModel> ceDetailsResponse;

  CeTempDetailsEntity({required this.ceDetailsResponse});

  @override
  List<Object?> get props => [];

}