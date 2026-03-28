import 'package:ceworkflow/app/feature/scorecard/data/models/scorecard_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ScorecardItemWidget extends StatelessWidget {
  FinancialYearData financialYearData;
  ScorecardItemWidget({super.key, required this.financialYearData});

  @override
  Widget build(BuildContext context) {
    String incentiveTitle = "Incentive: ";
    if(financialYearData.consistencyBonusAmount != null && financialYearData.consistencyBonusAmount != 0)
    {
      incentiveTitle = "Reward: ";
    }
    Color headerColor = Color(0xFFF2F2F2);
    int targetAchieveDiff = financialYearData.achieved - financialYearData.target;
    Widget rankWidget = const SizedBox();
    Widget achievedWidget = const SizedBox();
    if(targetAchieveDiff == 0)
    {
      achievedWidget = SizedBox(width: 24,height: 16,child: SvgPicture.asset("assets/figma_2/icons/target_equal.svg"));
    }else{
      achievedWidget = Container(
        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 2),
        decoration: BoxDecoration(
          color: targetAchieveDiff < 0 ? ColorWrapper.layerDanger : ColorWrapper.layerSuccess,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: Text(
          "${targetAchieveDiff > 0 ? "+$targetAchieveDiff" : "$targetAchieveDiff"}",
          style: TextStyleWrapper.textStyle400(
              color: targetAchieveDiff < 0 ? ColorWrapper.onLayerDanger : ColorWrapper.onLayerSuccess,
              fontSize: 14.sp
          ),
        ),
      );
    }
    if(financialYearData.rank == 1)
    {
      rankWidget = SvgPicture.asset("assets/figma_2/icons/rank_1.svg");
      headerColor = Color(0xFFFFFBEB);
    } else if(financialYearData.rank == 2)
    {
      rankWidget = SvgPicture.asset("assets/figma_2/icons/rank_2.svg");
      headerColor = Color(0xFFEEF7FF);
    }else if(financialYearData.rank == 3)
    {
      rankWidget = SvgPicture.asset("assets/figma_2/icons/rank_3.svg");
      headerColor = Color(0xFFFFF7EF);
    }else{
      rankWidget = Container(
        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 2),
        decoration: BoxDecoration(
          color: ColorWrapper.whiteColor,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
        child: Text(
          "#${financialYearData.rank}",
          style: TextStyleWrapper.textStyle400(
              color: ColorWrapper.controlHeadingTextColor,
              fontSize: 14.sp
          ),
        ),
      );
    }

    return Container(
      width: 100.w,
      margin: EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          border: Border.all(color: ColorWrapper.borderDefault,width: 0.5)
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 2),
            decoration: BoxDecoration(
              color: headerColor,
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            ),
            height: 4.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(
                      "Rank:",
                      style: TextStyleWrapper.textStyle400(
                          color: ColorWrapper.onLayerSecondary,
                          fontSize: 14.sp
                      ),
                    ),
                    const SizedBox(width: 4,),
                    rankWidget,
                  ],
                ),

                Row(
                  children: [
                    Text(
                      "Target: ",
                      style: TextStyleWrapper.textStyle400(
                          color: ColorWrapper.onLayerSecondary,
                          fontSize: 14.sp
                      ),
                    ),
                    const SizedBox(width: 4,),
                    Text(
                      "${financialYearData.achieved}/${financialYearData.target}",
                      style: TextStyleWrapper.textStyle600(
                          color: ColorWrapper.onLayerPrimary,
                          fontSize: 15.sp
                      ),
                    ),
                    const SizedBox(width: 8,),

                    achievedWidget
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 35.w,
                      child: Text.rich(
                          TextSpan(
                              text:'Year : ',
                              style: TextStyleWrapper.textStyle400(fontSize: 14.sp,color: ColorWrapper.onLayerSecondary),
                              children: <InlineSpan>[
                                TextSpan(
                                    text: financialYearData.year.toString(),
                                    style: TextStyleWrapper.textStyle600(fontSize: 15.sp,color: ColorWrapper.onLayerPrimary)
                                )
                              ]
                          )
                      ),
                    ),

                    SizedBox(
                      width: 35.w,
                      child: Text.rich(
                          TextSpan(
                              text:'Month : ',
                              style: TextStyleWrapper.textStyle400(fontSize: 14.sp,color: ColorWrapper.onLayerSecondary),
                              children: <InlineSpan>[
                                TextSpan(
                                    text: financialYearData.monthName.toString(),
                                    style: TextStyleWrapper.textStyle600(fontSize: 15.sp,color: ColorWrapper.onLayerPrimary)
                                )
                              ]
                          )
                      ),
                    ),
                  ],
                ),

                financialYearData.totalIncentiveAmount != null && financialYearData.totalIncentiveAmount != 0 ?
                Column(
                    children: [
                      const SizedBox(height: 8,),
                      Container(
                        width: 100.w,
                        padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                        decoration: BoxDecoration(
                          color: ColorWrapper.backgroundColor,
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                        child: Text.rich(
                            TextSpan(
                                text: incentiveTitle,
                                style: TextStyleWrapper.textStyle400(fontSize: 14.sp,color: ColorWrapper.onLayerSecondary),
                                children: <InlineSpan>[
                                  TextSpan(
                                      text: financialYearData.totalIncentiveAmount != null && financialYearData.totalIncentiveAmount != 0 ? "₹ ${financialYearData.totalIncentiveAmount}" : "-",
                                      style: TextStyleWrapper.textStyle600(fontSize: 15.sp,color: ColorWrapper.onLayerSuccess)
                                  ),
                                  if(financialYearData.consistencyBonusAmount != null && financialYearData.consistencyBonusAmount != 0 && financialYearData.incentiveAmount != null && financialYearData.incentiveAmount != 0)
                                    TextSpan(
                                        text: "  (₹ ${financialYearData.incentiveAmount} + ₹  ${financialYearData.consistencyBonusAmount})",
                                        style: TextStyleWrapper.textStyle400(fontSize: 15.sp,color: ColorWrapper.onLayerSecondary)
                                    )
                                ]
                            )
                        ),
                      ),
                    ],
                  ) :
                const SizedBox.shrink(),
                const SizedBox(height: 8,),
              ],
            ),
          )
        ],
      ),
    );
  }
}
