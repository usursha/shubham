import 'package:equatable/equatable.dart';

import '../../data/models/cm_synopsis_response.dart';

class CmSynopsisEntity extends Equatable{

  List<CmSynopsisResponse> cmSynopsisRes;

  CmSynopsisEntity({required this.cmSynopsisRes});

  @override
  List<Object?> get props => [cmSynopsisRes];

}