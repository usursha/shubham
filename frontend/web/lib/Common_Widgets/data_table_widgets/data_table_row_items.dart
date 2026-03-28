import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/checkbox_wrapper/checkbox_wrapper.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/app_svg_wrapper.dart';
import 'package:ops360/app/core/common/custom_network_image.dart';
import 'package:ops360/commons/extensions/int_extension.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/commons/images/images.dart';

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

Color getStatusColor(int value) {
  if (value >= 95) {
    return ColorWrapper.onLayerSuccess;
  } else if (value case >= 92 && < 95) {
    return ColorWrapper.onLayerWarning;
  } else if (value case >= 0 && < 92) {
    return ColorWrapper.onLayerDanger;
  } else {
    return ColorWrapper.onLayerDisabled;
  }
}

class DTRowUptimeTrend extends StatelessWidget {
  final String title;
  const DTRowUptimeTrend({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toIntOrNA.toString().addPercentSymbol,
      style: TextStyleWrapper.textStyle400(fontSize: 15, color: title.toInt.isNegative ? ColorWrapper.onLayerDanger : ColorWrapper.onLayerSuccess),
    );
  }
}

class DTRowMtdTxnItem extends StatelessWidget {
  final String mtdPerformance;
  const DTRowMtdTxnItem({super.key, required this.mtdPerformance});
  bool get isMtdPerformancePositive => int.tryParse(mtdPerformance) != null && int.parse(mtdPerformance) >= 0;
  bool get isMtdPerformanceIsNOTEmpty => mtdPerformance.isNotEmpty || mtdPerformance != 'NA';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: isMtdPerformancePositive ? ColorWrapper.layerSuccess : ColorWrapper.layerDanger, borderRadius: BorderRadius.circular(6)),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isMtdPerformanceIsNOTEmpty) ...[
            SvgPicture.asset(
              isMtdPerformancePositive ? Images.arrowUpRight : Images.arrowDownRight,
              height: 12,
              width: 12,
              colorFilter: ColorFilter.mode(isMtdPerformancePositive ? ColorWrapper.onLayerSuccess : ColorWrapper.onLayerDanger, BlendMode.srcIn),
            ),
            const Gap(4),
          ],
          Text(!isMtdPerformanceIsNOTEmpty ? "N/A" : '${isMtdPerformancePositive ? '+' : ''}$mtdPerformance%',
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyleWrapper.textStyle600(
                fontSize: 11,
                height: 1.1,
                color: isMtdPerformancePositive ? ColorWrapper.onLayerSuccess : ColorWrapper.onLayerDanger,
              )),
        ],
      ),
    );
  }
}

class DTRowGradeItem extends StatelessWidget {
  final String grade;
  const DTRowGradeItem({super.key, required this.grade});

  @override
  Widget build(BuildContext context) {
    String svg = '';

    switch (grade) {
      case "Presidential":
        svg = Images.presidentialGrade;
        break;
      case "Super Platinum":
        svg = Images.superPlatinumGrade;
        break;
      case "Platinum":
        svg = Images.platinumGrade;
        break;
      case "Gold":
        svg = Images.goldGrade;
        break;
      case "Silver":
        svg = Images.silverGrade;
        break;
      case "Bronze":
        svg = Images.bronzeGrade;
        break;
      case "New":
        svg = Images.newGrade;
        break;
      case "Star":
        svg = Images.starGrade;
        break;
      case "Lobby":
        svg = Images.lobbyGrade;
        break;
      case "VIP":
        svg = Images.vipGrade;
        break;
      case "PIPCritical":
        svg = Images.pipGrade;
        break;
      case "TSI":
        svg = Images.tsiGrade;
        break;
      case "Business Model":
        svg = Images.businessModalGrade;
        break;
      default:
        svg = '';
        break;
    }

    if (svg.isEmpty) return const SizedBox.shrink();
    return SvgPicture.asset(
      svg,
      height: 20,
      width: 20,
    );
  }
}

class DTRowUptimeStatus extends StatelessWidget {
  final int value;
  const DTRowUptimeStatus({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    if (value.isNullOrEmpty) {
      return Text(
        "N/A",
        style: TextStyleWrapper.textStyle600(
          fontSize: 15,
          color: getStatusColor(value),
        ),
      );
    }
    return AppSvgWrapper(
      Images.fireIcon,
      color: getStatusColor(value),
    );
  }
}

Widget gradeWidget({required String grade}) {
  String svg = 'assets/grade/new_grade.svg';
  switch (svg) {
    case "Presidential":
      svg = Images.presidentialGrade;
      break;
    case "Super Platinum":
      svg = Images.superPlatinumGrade;
      break;
    case "Platinum":
      svg = Images.platinumGrade;
      break;
    case "Gold":
      svg = Images.goldGrade;
      break;
    case "Silver":
      svg = Images.silverGrade;
      break;
    case "Bronze":
      svg = Images.bronzeGrade;
      break;
    case "New":
      svg = Images.newGrade;
      break;
    case "Star":
      svg = Images.starGrade;
      break;
    case "Lobby":
      svg = Images.lobbyGrade;
      break;
    case "VIP":
      svg = Images.vipGrade;
      break;
    case "PIPCritical":
      svg = Images.pipGrade;
      break;
    case "TSI":
      svg = Images.tsiGrade;
      break;
    case "Business Model":
      svg = Images.businessModalGrade;
      break;
    default:
      svg = '';
      break;
  }
  if (svg.isEmpty) return const SizedBox.shrink();
  return SvgPicture.asset(
    svg,
    height: 20,
    width: 20,
  );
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

class DTRowStringItem extends StatelessWidget {
  final String title;
  final Color? color;
  final TextStyle? textStyle;
  final int? maxLines;
  const DTRowStringItem({super.key, required this.title, this.color, this.textStyle, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      maxLines: maxLines,
      style: textStyle ?? TextStyleWrapper.textStyle400(fontSize: 15, color: color ?? ColorWrapper.onLayerPrimary),
    );
  }
}

class DTRowCheckBoxItem extends StatelessWidget {
  final bool value;
  final bool isDisabled;
  final void Function(bool value) onChanged;
  const DTRowCheckBoxItem({
    super.key,
    required this.value,
    required this.onChanged,
    this.isDisabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
        child: CheckBoxWrapper(
      value: value,
      onChanged: onChanged,
      isDisable: isDisabled,
    ));
  }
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
  const RowAllIndiaRankItem({super.key, required this.rank, required super.width, super.backgroundColor, super.height, super.padding, super.child});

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
      {super.key, required this.title, required this.imageUrl, required super.width, super.backgroundColor, super.height, super.child});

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

  const RowIconButtonItem({super.key, required this.onPressed, required super.width, this.icon, super.backgroundColor, super.height, super.child});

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
