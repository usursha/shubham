import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_row_item.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

import '../../../../core/common/custom_network_image.dart';
import '../../data/models/leader_board_response.dart';
import 'alert_dialog_content.dart';
import 'leaderboard_common_widgets.dart';

class CustomTableItemWidget extends StatelessWidget {
  final int? allIndiaRank;
  final List<LeaderBoardInnerResponse>? children;

  const CustomTableItemWidget({super.key, required this.children, required this.allIndiaRank});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: LeaderboardCommonWidgets.bodyColor(rank: allIndiaRank ?? 0),
        border: Border.all(color: borderColor(rank: allIndiaRank ?? 0)),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        children: [
          // Create a list of rows using Column
          for (int index = 0; index < (children?.length ?? 0); index++)
            Column(
              children: [
                _buildRow(context, children![index], index),
                // Show divider only if there are more children after the current one
                if (index < ((children?.length ?? 0) - 1))
                  const Divider(height: 0, thickness: 1, color: ColorWrapper.borderDefault, indent: 12, endIndent: 12),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildRow(BuildContext context, LeaderBoardInnerResponse listData, int index) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: (allIndiaRank ?? 0) <= 3
              ? SvgPicture.asset(height: 32, width: 32, LeaderboardCommonWidgets.rankPath(rank: allIndiaRank ?? 0))
              : Center(
                child: Text(
                  "# $allIndiaRank",
                  style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerSecondary),
                ),
              ),
        ),
        const Gap(16),
        Expanded(flex: 6, child: fullNameWidget(imagePath: listData.profilePic, name: listData.fullName)),
        const Gap(16),
        Expanded(
          flex: 4,
          child: RowTargetAchievedItem(
            target: listData.target ?? 0,
            achieved: listData.achieved ?? 0,
            constraints: const BoxConstraints(minWidth: 70.0),
            width: 10,
          ),
        ),
        const Gap(16),
        Expanded(
          flex: 4,
          child: rewardWidget(rewards: listData.reward, incentive: listData.incentiveAmount, consistencyBonus: listData.consistencyAmount),
        ),
        const Gap(16),
        Expanded(
          flex: 6,
          child: Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: Text(
              listData.location ?? "N/A",
              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
            ),
          ),
        ),
        const Gap(16),
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.only(left: 12.0),
            child: Text(
              listData.reportsTo ?? "N/A",
              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
            ),
          ),
        ),
        const Gap(16),
        Expanded(
          flex: 2,
          child: IconButton(
            onPressed: () {
              _showAlertDialog(context, listData);
            },
            icon: SvgPicture.asset("assets/images/profile_icon.svg", height: 16.25, width: 16.25),
          ),
        ),
      ],
    );
  }

  void _showAlertDialog(BuildContext context, LeaderBoardInnerResponse listData) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Center(
          child: AlertDialog(
            insetPadding: EdgeInsets.zero,
            contentPadding: EdgeInsets.zero,
            content: ProfileDetailsAlertDialogContent(
              rank: allIndiaRank == null ? "N/A" : allIndiaRank.toString(),
              incentive: listData.incentiveAmount,
              imagePath: listData.profilePic,
              totalReward: listData.reward ?? "N/A",
              bonus: listData.consistencyAmount,
              channelManager: listData.channelManager,
              zonalHead: listData.zonalHead,
              stateHead: listData.stateHead,
              nationalHead: listData.nationalHead,
              fullName: listData.fullName,
              location: listData.profileLocation,
              achieved: listData.achieved == null ? 'N/A' : listData.achieved.toString(),
              target: listData.target == null ? 'N/A' : listData.target.toString(),
            ),
          ),
        );
      },
    );
  }

  Color borderColor({required int rank}) {
    try {
      Map<int, Color> colorMap = {
        1: ColorWrapper.yellowBorderColor,
        2: ColorWrapper.darkGreyBorderColor,
        3: ColorWrapper.yellowBrownBorderColor,
      };
      return colorMap[rank] ?? ColorWrapper.borderDefault;
    } catch (e) {
      return ColorWrapper.borderDefault;
    }
  }

  Widget fullNameWidget({required String? imagePath, required String? name}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Gap(16),
      ClipOval(
        child: CustomNetworkImage(name: name ?? "", imagePath: imagePath ?? ""),
      ),
      const Gap(6),
      Text(
      name ?? "",
    style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),)
    ],);
  }

  Widget rewardWidget({required String? rewards, required String? incentive, required String? consistencyBonus}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 12.0),
          child: RowRewardItem(
            reward: rewards?.toEmpty('0') ?? "",
            incentive: incentive?.toEmpty('0.0'),
            consistencyBonus: consistencyBonus?.toEmpty('0.0'),
            width: 120,
            rewardsColor: ColorWrapper.chartIndigo,
          ),
        ),
      ],
    );
  }
}