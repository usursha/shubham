import 'package:equatable/equatable.dart';

import '../../data/models/ce_mapping_details_response.dart';

class CeMappingDetailsEntity extends Equatable{
  final List<CeTempMappingDetailsResponseModel> ceMappingDetailsResponseModel;

  const CeMappingDetailsEntity({required this.ceMappingDetailsResponseModel});

  @override
  List<Object?> get props => [ceMappingDetailsResponseModel];

}