import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:equatable/equatable.dart';

class ScoreCardEntity extends Equatable {
  final List<ScoreCardResponseModel> scorecardList;

  const ScoreCardEntity({required this.scorecardList});

  @override
  List<Object?> get props => [scorecardList];
}
