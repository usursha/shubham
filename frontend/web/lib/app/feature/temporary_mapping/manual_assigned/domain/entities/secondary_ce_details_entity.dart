import 'package:equatable/equatable.dart';

import '../../data/models/secondary_ce_details_response.dart';

class SecondaryCeDetailsEntity extends Equatable{

  final List<SecondaryCeDetailsResponseModel> secondaryCeDetailsResponseModel;

  const SecondaryCeDetailsEntity({required this.secondaryCeDetailsResponseModel});

  @override
  List<Object?> get props => [secondaryCeDetailsResponseModel];

}