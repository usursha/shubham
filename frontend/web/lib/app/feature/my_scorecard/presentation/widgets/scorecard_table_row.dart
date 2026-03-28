import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_row_item.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/user_incentive_model.dart';
import 'package:ops360/commons/extensions/num_extensions.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class ScorecardTableRow extends StatelessWidget {
  final List<double> constraints;
  final List<UserIncentive> rows;
  ScorecardTableRow({super.key, required this.constraints, required this.rows});
  final controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return RawScrollbar(
      controller: controller,
      thumbColor: ColorWrapper.onLayerPrimary,
      radius: const Radius.circular(8),
      trackVisibility: true,
      thickness: 4,
      child: ListView.separated(
          controller: controller,
          shrinkWrap: true,
          itemCount: rows.length,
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
                scrollDirection: Axis.horizontal,
                children: [
                  RowStringItem(
                    title: rows[index].year,
                    width: constraints[0],
                  ),
                  RowStringItem(
                    title: rows[index].month,
                    width: constraints[1],
                  ),
                  RowRankItem(
                    rank: rows[index].teamRank.toString(),
                    width: constraints[2],
                    rankTrendValue: rows[index].rankDifference.abs().toString(),
                    rankTrend: RankTrend.getTrend(rows[index].rankDifference.toInt()),
                  ),
                  RowAllIndiaRankItem(
                    rank: rows[index].allIndiaRank.toString(),
                    width: constraints[3],
                  ),
                  RowTargetAchievedItem(
                    target: rows[index].target.toInt(),
                    achieved: rows[index].achieved.toInt(),
                    width: constraints[4],
                  ),
                  RowRewardItem(
                    rewardsColor: ColorWrapper.chartIndigo,
                    width: constraints[5],
                    reward: rows[index].incentiveAmount.toEmptyString(0),
                  ),
                ],
              ),
            );
          }),
    );
  }
}
