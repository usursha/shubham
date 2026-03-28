import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/temporary_mapping/manual_assigned/data/models/ce_mapping_details_response.dart';



class CeMappingDetailsEntity extends Equatable{
  final CeMappingListResponseModel ceMappingDetailsResponseModel;

  const CeMappingDetailsEntity({required this.ceMappingDetailsResponseModel});

  @override
  List<Object?> get props => [ceMappingDetailsResponseModel];

}