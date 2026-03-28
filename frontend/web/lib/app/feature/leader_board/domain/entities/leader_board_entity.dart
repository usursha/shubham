import 'package:equatable/equatable.dart';

import '../../data/models/leader_board_response.dart';

class LeaderBoardEntity extends Equatable{
  final int totalCount;
  final List<LeaderBoardListdatum>? leaderBoardDataList;

  const LeaderBoardEntity({required this.totalCount, required this.leaderBoardDataList});

  @override
  List<Object?> get props => [totalCount,leaderBoardDataList];

}