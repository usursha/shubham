import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ops360/app/core/common/custom_network_image.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/commons/images/images.dart';

enum TableRowType {
  string,
  rank,
  allIndiaRank,
  targetAchieved,
  reward,
  imageString,
  iconButton,
}

enum RankTrend {
  improved, // Green
  declined, // Red
  unchanged; // Grey

  static RankTrend getTrend(int value) {
    if (value.isNegative) return RankTrend.declined;
    if (value == 0) return RankTrend.unchanged;
    return RankTrend.improved;
  }
}

enum TargetStatus {
  exceeds, // Green (Target exceeded)
  belowTarget, // Red (Target not reached)
  onTarget // Grey (Exactly met target)
}

class TableRowBase extends StatelessWidget {
  final double? height;
  final double width;
  final Color? backgroundColor;
  final Widget? child;
  final EdgeInsets? padding;
  const TableRowBase({
    super.key,
    this.height = 60,
    required this.width,
    this.backgroundColor,
    this.padding,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        height: height ?? 60,
        width: width,
        color: backgroundColor,
        padding: padding ??
            const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),
        child: child);
  }
}

class RowStringItem extends TableRowBase {
  final String title;
  const RowStringItem(
      {super.key, required this.title, required super.width, super.backgroundColor, super.height, super.child});

  @override
  Widget get child => Text(
        title,
        style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
      );
}

class RowRankItem extends TableRowBase {
  final String rank;
  final String rankTrendValue;
  final RankTrend rankTrend;
  RowRankItem(
      {super.key,
      required this.rank,
      required this.rankTrendValue,
      required this.rankTrend,
      required super.width,
      super.backgroundColor,
      super.height,
      super.child}) {
    getRankTrend();
  }

  Color? color;
  Color? textColor;
  String? icon;

  void getRankTrend() {
    switch (rankTrend) {
      case RankTrend.improved:
        color = ColorWrapper.layerSuccess;
        textColor = ColorWrapper.onLayerSuccess;
        icon = Images.arrowFilledUpIcon;
        break;
      case RankTrend.declined:
        color = ColorWrapper.layerDanger;
        textColor = ColorWrapper.onLayerDanger;
        icon = Images.arrowFilledDownIcon;
        break;
      case RankTrend.unchanged:
        color = ColorWrapper.layerLevel0;
        textColor = ColorWrapper.onLayerTertiary;
        icon = Images.equalIcon;
        break;
    }
  }

  @override
  Widget get child => Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: 8,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 40),
            child: Text(
              "# $rank",
              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
            ),
          ),
          Container(
            height: 18,
            constraints: const BoxConstraints(minWidth: 30, minHeight: 20),
            padding: const EdgeInsets.symmetric(
              horizontal: 3.0,
            ),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                if (rankTrend != RankTrend.unchanged)
                  Text(
                    rankTrendValue,
                    style: TextStyleWrapper.textStyle400(fontSize: 11, color: textColor, height: 1),
                  ),
                SvgPicture.asset(
                  icon!,
                  colorFilter: ColorFilter.mode(textColor!, BlendMode.srcIn),
                )
              ],
            ),
          )
        ],
      );
}

class RowAllIndiaRankItem extends TableRowBase {
  final String rank;
  const RowAllIndiaRankItem(
      {super.key,
      required this.rank,
      required super.width,
      super.backgroundColor,
      super.height,
      super.padding,
      super.child});

  @override
  EdgeInsets? get padding => const EdgeInsets.symmetric(horizontal: 16, vertical: 12);

  @override
  Widget get child {
    String image;
    switch (rank) {
      case "1":
        image = Images.rankOne;
        break;
      case "2":
        image = Images.rankTwo;
        break;
      case "3":
        image = Images.rankThree;
        break;
      default:
        image = "";
        break;
    }

    if (image.isNotEmpty) {
      return SvgPicture.asset(
        image,
        height: 32,
        width: 32,
        alignment: Alignment.topLeft,
      );
    }

    return Text(
      "# $rank",
      style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
    );
  }
}

class RowTargetAchievedItem extends TableRowBase {
  final int target;
  final int achieved;
  final BoxConstraints? constraints;
  RowTargetAchievedItem(
      {super.key,
      required this.target,
      required this.achieved,
      this.constraints,
      required super.width,
      super.backgroundColor,
      super.height,
      super.child}) {
    getRankTrend();
  }

  Color? color;
  Color? textColor;
  String? icon;

  int get difference => achieved - target;

  TargetStatus get targetStatus => difference.isNegative
      ? TargetStatus.belowTarget
      : difference == 0
          ? TargetStatus.onTarget
          : TargetStatus.exceeds;

  void getRankTrend() {
    switch (targetStatus) {
      case TargetStatus.exceeds:
        color = ColorWrapper.layerSuccess;
        textColor = ColorWrapper.onLayerSuccess;
        icon = "+";
        break;
      case TargetStatus.belowTarget:
        color = ColorWrapper.layerDanger;
        textColor = ColorWrapper.onLayerDanger;
        icon = "-";
        break;
      case TargetStatus.onTarget:
        color = ColorWrapper.layerLevel0;
        textColor = ColorWrapper.onLayerTertiary;
        icon = "=";
        break;
    }
  }

  @override
  Widget get child => Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 8,
        children: [
          ConstrainedBox(
            constraints: constraints == null ? const BoxConstraints(minWidth: 64) : constraints!,
            child: Text(
              "$achieved/$target",
              style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            constraints: const BoxConstraints(minWidth: 24, minHeight: 18),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  icon!,
                  style: TextStyleWrapper.textStyle400(fontSize: 11, color: textColor, height: 0.8),
                ),
                if (targetStatus != TargetStatus.onTarget) ...[
                  // const Gap(2),
                  Text(
                    difference.abs().toString(),
                    style: TextStyleWrapper.textStyle400(fontSize: 11, color: textColor, height: 0.8),
                  ),
                ],
              ],
            ),
          )
        ],
      );
}

class RowRewardItem extends TableRowBase {
  final String reward;
  final String? incentive;
  final String? consistencyBonus;
  final Color? rewardsColor;
  const RowRewardItem(
      {super.key,
      required this.reward,
      this.incentive,
      this.consistencyBonus,
      this.rewardsColor,
      required super.width,
      super.backgroundColor,
      super.height,
      super.child});

  @override
  // TODO: implement padding
  EdgeInsets? get padding => const EdgeInsets.symmetric(
        horizontal: 0,
        vertical: 0,
      );

  @override
  Widget get child {
    if (reward.isEmpty) {
      return Align(
        alignment: rewardsColor == null ? Alignment.center : Alignment.centerLeft,
        child: Text(
          '-',
          textAlign: TextAlign.right,
          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerTertiary),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          reward.addRupeeSymbol,
          style: TextStyleWrapper.textStyle400(fontSize: 15, color: rewardsColor ?? ColorWrapper.onLayerSuccess),
        ),
        if (incentive != null || consistencyBonus != null)
          Text(
            "(${incentive.addRupeeSymbol} + ${consistencyBonus.addRupeeSymbol})",
            style: TextStyleWrapper.textStyle400(fontSize: 12, color: ColorWrapper.onLayerSecondary),
          ),
      ],
    );
  }
}

class RowImageStringItem extends TableRowBase {
  final String title;
  final String imageUrl;
  const RowImageStringItem(
      {super.key,
      required this.title,
      required this.imageUrl,
      required super.width,
      super.backgroundColor,
      super.height,
      super.child});

  @override
  EdgeInsets? get padding => const EdgeInsets.symmetric(horizontal: 16, vertical: 8);

  @override
  Widget get child => ListTile(
        leading: ClipOval(
          child: CustomNetworkImage(
            name: title,
            imagePath: imageUrl,
            height: 36,
            width: 36,
          ),
        ),
        title: Text(
          title,
          style: TextStyleWrapper.textStyle400(fontSize: 15, color: ColorWrapper.onLayerPrimary),
        ),
      );
}

class RowIconButtonItem extends TableRowBase {
  final VoidCallback? onPressed;
  final Widget? icon;

  const RowIconButtonItem(
      {super.key,
      required this.onPressed,
      required super.width,
      this.icon,
      super.backgroundColor,
      super.height,
      super.child});

  @override
  // TODO: implement padding
  EdgeInsets? get padding => const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      );

  @override
  Widget get child => Center(
        child: IconButton(
          constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          onPressed: onPressed,
          padding: EdgeInsets.zero,
          icon: icon ??
              SvgPicture.asset(
                Images.userRoundedIcon,
                height: 16.5,
                width: 16.5,
              ),
        ),
      );
}
