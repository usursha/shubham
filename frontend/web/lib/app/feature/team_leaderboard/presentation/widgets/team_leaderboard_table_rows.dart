import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_row_item.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/alert_dialog_content.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_list/team_lblist_bloc.dart';
import 'package:ops360/commons/extensions/num_extensions.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

import '../../../leader_board/presentation/widgets/no_results_widget.dart';

class TeamLeaderboardTableRows extends StatelessWidget {
  final List<double> constraints;
  final ScrollController controllerHorizontal;

  TeamLeaderboardTableRows({super.key, required this.constraints, required this.controllerHorizontal});

  @override
  Widget build(BuildContext context) {
    var teamLbBloc = context.read<TeamLBListBloc>();
    return BlocBuilderWrapper<TeamLBListBloc, TeamLBListState>(
      onSuccess: (context, state) {
        var listItem = teamLbBloc.searchController.text.trim().isEmpty ? state.teamLBList : state.searchedList;
        //
        // if (listItem.isEmpty) {
        //   return const NoResultsWidget();
        // }

        return ListView.separated(
            controller: controllerHorizontal,
            physics: const AlwaysScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: listItem.length,
            separatorBuilder: (context, index) => const Divider(
                  height: 0.5,
                  color: ColorWrapper.borderDefault,
                ),
            itemBuilder: (context, index) {
              return Container(
                color: index.isOdd ? ColorWrapper.tableRowOdd : ColorWrapper.tableRowEven,
                height: 60,
                child: ListView(
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  children: [
                    /// Rank
                    RowRankItem(
                      rank: listItem[index].rank.toString(),
                      width: constraints[0],
                      rankTrendValue: listItem[index].diffPreviousRank.abs().toString(),
                      rankTrend: RankTrend.getTrend(listItem[index].diffPreviousRank.toInt()),
                    ),

                    /// All India Rank
                    RowAllIndiaRankItem(
                      width: constraints[1],
                      rank: listItem[index].allIndiaRank.toString(),
                    ),

                    /// Full name with profile pic
                    RowImageStringItem(
                      title: listItem[index].userDisplayName,
                      width: constraints[2],
                      imageUrl: listItem[index].profilePic,
                    ),

                    /// Target Achieved
                    RowTargetAchievedItem(
                      target: listItem[index].target.toInt(),
                      achieved: listItem[index].achieved.toInt(),
                      width: constraints[3],
                    ),

                    /// Reward
                    RowRewardItem(
                      width: constraints[4],
                      rewardsColor: ColorWrapper.chartIndigo,
                      reward: listItem[index].reward.toEmpty('0.0'),
                      incentive: listItem[index].incentive.toEmpty('0.0'),
                      consistencyBonus: listItem[index].consistencyBonus.toEmpty('0.0'),
                    ),

                    /// Location
                    RowStringItem(
                      title: listItem[index].location.nullOrEmptyToNA,
                      width: constraints[5],
                    ),

                    /// view in profile dialog
                    RowIconButtonItem(
                      width: constraints[6],
                      onPressed: () {
                        var teamDetail = listItem[index];
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return Center(
                              child: AlertDialog(
                                  insetPadding: EdgeInsets.zero,
                                  contentPadding: EdgeInsets.zero,
                                  content: ProfileDetailsAlertDialogContent(
                                    rank: teamDetail.allIndiaRank.toString().nullOrEmptyToNA,
                                    incentive: teamDetail.incentive.toString().nullOrEmptyToNA,
                                    totalReward: teamDetail.reward.toString(),
                                    bonus: teamDetail.consistencyBonus.toString(),
                                    channelManager: teamDetail.cmFullname,
                                    zonalHead: teamDetail.rcmFullname,
                                    stateHead: teamDetail.scmFullname,
                                    nationalHead: teamDetail.nationalHead,
                                    fullName: teamDetail.userDisplayName,
                                    location: teamDetail.location,
                                    achieved: teamDetail.achieved.toEmptyString(),
                                    target: teamDetail.target.toEmptyString().nullOrEmptyToNA,
                                    imagePath: teamDetail.profilePic,
                                  )),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
}
