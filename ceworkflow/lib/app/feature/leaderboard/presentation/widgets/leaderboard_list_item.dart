import 'dart:convert';
import 'dart:typed_data';

import 'package:ceworkflow/app/feature/leaderboard/data/models/apply_filter_response_model.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LeaderboardListItem extends StatelessWidget {
  final RankChild rankChild;
  final int allIndiaRank;
  final bool enableBorder;
  final String searchText;
  LeaderboardListItem({super.key, required this.rankChild, required this.allIndiaRank, this.enableBorder = true, required this.searchText});

  @override
  Widget build(BuildContext context) {
    String incentiveTitle = "Incentive: ";
    if(rankChild.consistencyAmount != null && rankChild.consistencyAmount != 0)
    {
      incentiveTitle = "Reward: ";
    }
    int targetAchieveDiff = rankChild.achieved - rankChild.target;
    Widget achievedWidget = const SizedBox();
    if(targetAchieveDiff == 0)
    {
      achievedWidget = Container(
          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
          decoration: BoxDecoration(
            color: ColorWrapper.layerLevel0,
            borderRadius: BorderRadius.all(Radius.circular(4)),
          ),
          child: SvgPicture.asset("assets/figma_2/icons/target_equal.svg",width: 14.sp,height: 14.sp,));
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

    return Container(
      width: 100.w,
      margin: EdgeInsets.symmetric(horizontal: 12),
      padding: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        // color: Colors.yellow,
          border: Border(
            bottom: BorderSide(
              color: enableBorder ? ColorWrapper.borderDefault : Colors.transparent
            )
          ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              rankChild.profilePicture.isEmpty ?
              CircleAvatar(
                radius: 16.sp,
                child: Text(
                  "${rankChild.fullName[0]}",
                  style: TextStyleWrapper.textStyle600(color: ColorWrapper.chartIndigo,fontSize: 16),
                ),
                backgroundColor: ColorWrapper.chartIndigo.withOpacity(0.1),
              ) :
              ClipOval(
                child: Image.network(
                  rankChild.profilePicture,
                  fit: BoxFit.cover,
                  height: 35.sp,
                  width: 35.sp,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return SizedBox(
                      width: 35.sp,
                        height: 35.sp,
                        child: SmallCircularLoader());
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return CircleAvatar(
                      radius: 17.5.sp,
                      child: Text(
                        "${rankChild.fullName[0]}",
                        style: TextStyleWrapper.textStyle600(color: ColorWrapper.chartIndigo,fontSize: 16.sp),
                      ),
                      backgroundColor: ColorWrapper.chartIndigo.withOpacity(0.1),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8,),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _highlightText(rankChild.fullName, searchText),
                    Text(
                      "${rankChild.location}",
                      style: TextStyleWrapper.textStyle400(
                          color: ColorWrapper.onLayerSecondary,
                          fontSize: 14.sp
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8,),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Target",
                    style: TextStyleWrapper.textStyle400(
                        color: ColorWrapper.controlHeadingTextColor,
                        fontSize: 14.sp
                    ),
                  ),
                  const SizedBox(height: 2,),
                  Row(
                    children: [
                      Text(
                        "${rankChild.achieved}/${rankChild.target}",
                        style: TextStyleWrapper.textStyle600(
                            color: ColorWrapper.onLayerPrimary,
                            fontSize: 15.sp
                        ),
                      ),
                      const SizedBox(width: 8,),

                      achievedWidget
                    ],
                  )
                ],
              )
            ],
          ),
          if(rankChild.incentiveAmount != null && rankChild.incentiveAmount != "0" && rankChild.reward != null && rankChild.reward != "0" && rankChild.consistencyAmount != null && rankChild.consistencyAmount != "0")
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
                          style: TextStyleWrapper.textStyle400(fontSize: 14.sp,color: ColorWrapper.controlHeadingTextColor),
                          children: <InlineSpan>[
                            TextSpan(
                                text: "₹ ${rankChild.reward}",
                                style: TextStyleWrapper.textStyle600(fontSize: 15.sp,color: ColorWrapper.chartIndigo)
                            ),
                            if(rankChild.consistencyAmount != null && rankChild.consistencyAmount != 0)
                              TextSpan(
                                  text: "  (₹ ${rankChild.incentiveAmount} + ₹ ${rankChild.consistencyAmount})",
                                  style: TextStyleWrapper.textStyle400(fontSize: 15.sp,color: ColorWrapper.onLayerSecondary)
                              )
                          ]
                      )
                  ),
                ),
              ],
            ),
          // if(enableBorder)
          //   const SizedBox(height: 8,),
        ],
      )
    );
  }

  Widget _highlightText(String text, String query) {
    if (query.isEmpty) return Text(text,style: TextStyleWrapper.textStyle600(
        color: ColorWrapper.onLayerPrimary,
        fontSize: 16.sp
    ));

    final matches = text.toLowerCase().indexOf(query.toLowerCase());
    if (matches < 0) return Text(
        text,style: TextStyleWrapper.textStyle600(
        color: ColorWrapper.onLayerPrimary,
        fontSize: 16.sp
    ));

    final beforeMatch = text.substring(0, matches);
    final matchText = text.substring(matches, matches + query.length);
    final afterMatch = text.substring(matches + query.length);

    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: beforeMatch, style: TextStyleWrapper.textStyle600(
              color: ColorWrapper.onLayerPrimary,
              fontSize: 16.sp
          )),
          TextSpan(
              text: matchText,
              style: TextStyleWrapper.textStyle600(
                  color: ColorWrapper.onLayerDanger,
                  fontSize: 16.sp
              )),
          TextSpan(text: afterMatch, style: TextStyleWrapper.textStyle600(
            color: ColorWrapper.onLayerPrimary,
            fontSize: 16.sp
        )),
        ],
      ),
    );
  }

  Uint8List convertBase64ToImage(String base64String) {
    return base64Decode(base64String);
  }
}
