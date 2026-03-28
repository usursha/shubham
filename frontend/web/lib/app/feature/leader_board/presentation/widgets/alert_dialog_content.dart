import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/title_value_wrapper/title_value_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../../../core/common/custom_network_image.dart';
import 'leaderboard_common_widgets.dart';


class ProfileDetailsAlertDialogContent extends StatelessWidget {
  final String rank;
  final String? incentive;
  final String totalReward;
  final String? bonus;
  final String? fullName;
  final String? location;
  final String? target;
  final String? achieved;
  String? nationalHead;
  String? stateHead;
  String? zonalHead;
  String? channelManager;
  String? imagePath;

  double cardHeight = 325;

  ProfileDetailsAlertDialogContent(
      {super.key,
      required this.rank,
      required this.incentive,
      required this.totalReward,
      required this.bonus,
      required this.channelManager,
      required this.nationalHead,
      required this.stateHead,
      required this.fullName,
      required this.imagePath,
      required this.location,
      required this.achieved,
      required this.zonalHead,
      required this.target});

  @override
  Widget build(BuildContext context) {
    if(channelManager == null && stateHead == null){
      cardHeight = cardHeight - 30;
    }
    if(bonus == null || bonus == "0"){
      cardHeight = cardHeight - 44;
    }
    return Container(
      height: cardHeight,
      width: 632,
      decoration: BoxDecoration(color: ColorWrapper.whiteColor, borderRadius: BorderRadius.circular(8.0)),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 18.0, left: 16.0, right: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Profile Details",
                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.blackColor1, fontSize: 16),
                ),
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: SvgPicture.asset(
                    "assets/images/cross_icon.svg",
                    height: 12.5,
                    width: 12.5,
                  ),
                )
              ],
            ),
          ),
          const Gap(4),
          const Divider(
            thickness: 1.0,
            color: ColorWrapper.borderDefault,
          ),
          const Gap(8),
          Padding(
            padding: const EdgeInsets.only(bottom: 10.0, left: 16.0, right: 16.0),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                      color: LeaderboardCommonWidgets.bodyColor(rank: int.tryParse(rank) ?? 0), borderRadius: BorderRadius.circular(8.0)),
                  child: Row(
                    children: [
                      Text(
                        "All India Rank:",
                        style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
                      ),
                      const Gap(8),
                      int.parse(rank) > 3
                          ? Text(
                              rank,
                              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
                            )
                          : SvgPicture.asset(
                              height: 32,
                              width: 32,
                              fit: BoxFit.fill,
                              LeaderboardCommonWidgets.rankPath(rank: int.parse(rank))),
                      const Spacer(),
                      TitleValueWrapper(
                        title: 'Incentive:  ',
                        titleStyle: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
                        value: '₹ $incentive',
                        valueStyle: TextStyleWrapper.textStyle600(fontSize: 15, color: ColorWrapper.chartIndigo),
                      )
                    ],
                  ),
                ),
                const Gap(8),
                profileWidget(
                    imagePath: imagePath ?? "",
                    fullName: fullName ?? "N/A",
                    location: location ?? "N/A",
                    target: target ?? "N/A",
                    achieved: achieved ?? "N/A"),
                const Gap(8),
                if(bonus != null && bonus != "0")
                Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(6.0), color: ColorWrapper.tableRowHover),
                  height: 36,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      TitleValueWrapper(
                        title: "Reward:  ",
                        value: "₹ $totalReward",
                        titleStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 15),
                        valueStyle: TextStyleWrapper.textStyle600(color: ColorWrapper.chartIndigo, fontSize: 15),
                      ),
                      const Gap(10),
                      if (incentive != null && bonus != null)
                        Text("(₹ $incentive + ₹ $bonus)",
                            style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 15))
                    ],
                  ),
                ),
                if(bonus != null && bonus != "0")
                const Gap(8),
                const Divider(
                  thickness: 1.0,
                  color: ColorWrapper.borderDefault,
                ),
                const Gap(12),
                GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 10,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    if (nationalHead?.isNotEmpty ?? false)
                      TitleValueWrapper(
                        title: "National Head       :  ",
                        value: nationalHead!,
                        titleStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                        valueStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerPrimary, fontSize: 15),
                      ),
                    if (stateHead?.isNotEmpty ?? false)
                      TitleValueWrapper(
                        title: "State Head             :  ",
                        value: stateHead!,
                        titleStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                        valueStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerPrimary, fontSize: 15),
                      ),
                    if (zonalHead?.isNotEmpty ?? false)
                      TitleValueWrapper(
                        title: "Zonal Head            :  ",
                        value: zonalHead!,
                        titleStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                        valueStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerPrimary, fontSize: 15),
                      ),
                    if (channelManager?.isNotEmpty ?? false)
                      TitleValueWrapper(
                        title: "Channel Manager :  ",
                        value: channelManager!,
                        titleStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
                        valueStyle: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerPrimary, fontSize: 15),
                      ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget profileWidget(
      {required String imagePath,
      required String fullName,
      required String location,
      required String target,
      required String achieved}) {
    return Row(children: [
      CustomNetworkImage(name: fullName,imagePath: imagePath,height: 48,width: 48),
      const Gap(10),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            fullName,
            style: TextStyleWrapper.textStyle600(color: ColorWrapper.onLayerPrimary, fontSize: 16),
          ),
          Text(
            location,
            style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
          )
        ],
      ),
      const Spacer(),
      Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            "Target",
            style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerTertiary, fontSize: 15),
          ),
          Text(
            "$achieved/$target",
            style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerPrimary, fontSize: 15),
          )
        ],
      )
    ]);
  }
}
