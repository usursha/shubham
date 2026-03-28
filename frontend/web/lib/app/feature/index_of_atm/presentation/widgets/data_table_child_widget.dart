import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/app/core/routing/auto_route.gr.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/bank_data_model.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/index_of_atm_list_model.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/widgets/table_child_item.dart';
import 'package:ops360/commons/extensions/int_extension.dart';
import 'package:ops360/commons/images/images.dart';

import '../../../../../Utils/Constants/size.dart';

class DataTableChildWidget extends StatelessWidget {
  final AtmModel item;
  const DataTableChildWidget({super.key, required this.item});

  bool get isMtdPerformancePositive => int.tryParse(item.mtdPerformance) != null && int.parse(item.mtdPerformance) >= 0;
  bool get isMtdPerformanceIsNOTEmpty => item.mtdPerformance.isNotEmpty || item.mtdPerformance != 'NA';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 2520,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          TableChildItem(
              value: item.atmId,
              onTap: () async {
                context.router.push(AtmDetailsRouteNew(
                  atmId: item.atmId,
                  nameOfCE: item.channelExecutive,
                ));

                print("ATMIATMIDATMID");
              },
              width: 150),
          TableChildItem(value: item.bankName, width: 150),
          Container(
            width: 100,
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Center(child: gradeWidget(grade: item.grade)),
          ),
          TableChildItem(value: item.address, width: 200),
          TableChildItem(
            alignment: Alignment.centerLeft,
            value: item.machineStatus,
            width: 120,
          ),
          TableChildItem(
            value: item.openTickets.toString(),
            width: 120,
            alignment: Alignment.centerLeft,
          ),

          /// uptime status
          Container(
              width: 120,
              padding: const EdgeInsets.only(left: 18, bottom: 28, right: 18),
              child: uptimeStatusWidget(value: item.mtdUptime)),

          /// mtd uptime
          Container(
              width: 120,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 18, bottom: 32, right: 18),
              child: Text(
                "${item.mtdUptime}%",
                style: GoogleFonts.lato(
                  textStyle: TextStyle(
                    fontSize: 15,
                    fontWeight: AppSize.fw600,
                    letterSpacing: -0.4,
                    color: getStatusColor(item.mtdUptime),
                  ),
                ),
              )),

          /// mtd transaction perfomance with icon
          TableChildItem(
            value: "",
            width: 120,
            child: Center(
              child: Container(
                decoration: BoxDecoration(
                    color: isMtdPerformancePositive ? ColorWrapper.layerSuccess : ColorWrapper.layerDanger,
                    borderRadius: BorderRadius.circular(6)),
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
                        colorFilter: ColorFilter.mode(
                            isMtdPerformancePositive ? ColorWrapper.onLayerSuccess : ColorWrapper.onLayerDanger,
                            BlendMode.srcIn),
                      ),
                      const Gap(4),
                    ],
                    Text(
                        !isMtdPerformanceIsNOTEmpty
                            ? "N/A"
                            : '${isMtdPerformancePositive ? '+' : ''}${item.mtdPerformance}%',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyleWrapper.textStyle600(
                          fontSize: 11,
                          height: 1.1,
                          color: isMtdPerformancePositive ? ColorWrapper.onLayerSuccess : ColorWrapper.onLayerDanger,
                        )),
                  ],
                ),
              ),
            ),
          ),
          TableChildItem(value: item.uptimeTrend.isNotEmpty ? item.uptimeTrend : "NA", width: 120),
          TableChildItem(
              value: item.transactionTrend,
              fontColor: item.transactionTrend.contains('-') ? AppColor.redColor : AppColor.greenFlagColor,
              width: 120),
          TableChildItem(value: item.channelExecutive.isNotEmpty ? item.channelExecutive : "NA", width: 200),
          TableChildItem(
              value: item.secondaryChannelExecutive.isNotEmpty ? item.secondaryChannelExecutive : "NA", width: 200),
          TableChildItem(value: item.lastVisitedOn.isNotEmpty ? item.lastVisitedOn : "NA", width: 200),
        ],
      ),
    );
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

  Widget uptimeStatusWidget({required int value}) {
    if (value.isNullOrEmpty) {
      return Text(
        "N/A",
        style: GoogleFonts.lato(
          textStyle: TextStyle(
            fontSize: 15,
            fontWeight: AppSize.fw600,
            letterSpacing: -0.4,
            color: getStatusColor(item.mtdUptime),
          ),
        ),
      );
    }

    if (value < 92.00) {
      return SvgPicture.asset("assets/images/fire_image.svg", color: ColorWrapper.primaryColor);
    } else if (value >= 92.00 && value < 95.00) {
      return SvgPicture.asset("assets/images/fire_image.svg", color: AppColor.orangeFlagColor);
    } else if (value >= 95.00) {
      return SvgPicture.asset("assets/images/fire_image.svg", color: AppColor.greenFlagColor);
    }
    return const SizedBox();
  }

  Color getStatusColor(int value) {
    if (value >= 95) {
      return AppColor.greenFlagColor;
    } else if (value case >= 92 && < 95) {
      return AppColor.orangeFlagColor;
    } else if (value case >= 0 && < 92) {
      return ColorWrapper.primaryColor;
    } else {
      return AppColor.greyLightColor;
    }
  }
}
