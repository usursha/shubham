import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class MachinesWidget extends ConsumerWidget {
  bool isPopup;
  MachinesWidget({super.key, this.isPopup = false});

  @override
  Widget build(BuildContext context, ref) {
    final dashboardScreenLtResponse = ref.watch(languageProvider).dashboardScreenLtResponse;

    return Expanded(
        child: InkWell(
          onTap: ()
          {
            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                screen: "HomeScreen",
                action: "Machines card clicked"
            ));
            if(!isPopup)
            {
              DialogUtils.showMachinesDialouge(context);
            }
          },
          child: Container(
            height: isPopup ? 350 : 165,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(10),
                ),
                border: Border.all(color: isPopup ? CeColors.cardColor : CeColors.borderColor),
                color: CeColors.cardColor
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              children: [

                SizedBox(height: 8,),

                Padding(
                  padding: !isPopup ? const EdgeInsets.symmetric(horizontal: 8.0) : EdgeInsets.zero,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardMachines, 'Machines')}',
                            style: TextStyleWrapper.textStyle500(fontSize: !isPopup ? 17.sp : 22.sp,)
                        ),
                      ),
                      isPopup
                          ? InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                          child: Icon(Icons.close,color: CeColors.redColor,))
                          : Container(),
                    ],
                  ),
                ),

                ref.watch(homeScreenController).isAllMachinesLoaded ?
                Expanded(child: SmallCircularLoader()) :
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: !isPopup ? const EdgeInsets.symmetric(horizontal: 8.0) : EdgeInsets.zero,
                        child: Text.rich(
                            TextSpan(
                                text:'${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardNumberOfAssignedMachines, 'Assigned machines')} : ',
                                style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.5.sp : 18.sp,color: CeColors.grayColor),
                                children: <InlineSpan>[
                                  TextSpan(
                                      text: ref.watch(homeScreenController).atmCount == null ? "" : "${ref.watch(homeScreenController).atmCount?? ""}",
                                      style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.5.sp : 18.sp,color: CeColors.redColor)
                                  )
                                ]
                            )
                        ),
                      ),
                      Container(
                        height: isPopup ? 220 : 100,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: SfCircularChart(
                                  margin: EdgeInsets.zero,
                                  palette: [
                                    Color(0xFF4C6FFF),
                                    Color(0xFFFF4C4C),
                                  ],
                                  // legend: Legend(alignment: ChartAlignment.center,isVisible: true,isResponsive: false,position: LegendPosition.right),
                                  series: <CircularSeries>[
                                    // Render pie chart
                                    PieSeries<ChartData, String>(
                                        dataSource: [
                                          ChartData(ref.watch(homeScreenController).large, double.parse(ref.watch(homeScreenController).large ?? "0")),
                                          ChartData(ref.watch(homeScreenController).small, double.parse(ref.watch(homeScreenController).small ?? "0")),
                                        ],
                                        pointColorMapper:(ChartData data, _) => data.color,
                                        xValueMapper: (ChartData data, _) => data.x,
                                        yValueMapper: (ChartData data, _) => data.y
                                    )
                                  ]
                              ),
                            ),

                            if(!isPopup)
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SvgPicture.asset('assets/images/blue_circle_icon.svg'),
                                        const SizedBox(width: 3,),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                                ref.watch(homeScreenController).large,
                                                style: TextStyleWrapper.textStyle600(fontSize: !isPopup ? 15.sp : 18.sp,color: CeColors.blackColor)
                                            ),
                                            Text(
                                                'Up',
                                                style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.sp : 18.sp,color: CeColors.grayColor)
                                            )
                                          ],
                                        )
                                      ],
                                    ),

                                    SizedBox(height: 8,),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SvgPicture.asset('assets/images/red_circle_icon.svg'),
                                        const SizedBox(width: 3,),
                                        Column(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                                ref.watch(homeScreenController).small,
                                                style: TextStyleWrapper.textStyle600(fontSize: !isPopup ? 15.sp : 18.sp,color: CeColors.blackColor)
                                            ),
                                            Text(
                                                'Down',
                                                style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.sp : 18.sp,color: CeColors.grayColor)
                                            )
                                          ],
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              )
                          ],
                        ),
                      ),

                      if (isPopup)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SvgPicture.asset('assets/images/blue_circle_icon.svg'),
                                  const SizedBox(width: 3,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          ref.watch(homeScreenController).large,
                                          style: TextStyleWrapper.textStyle600(fontSize: !isPopup ? 15.sp : 18.sp,color: CeColors.blackColor)
                                      ),
                                      Text(
                                          'Up',
                                          style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.sp : 18.sp,color: CeColors.grayColor)
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),

                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SvgPicture.asset('assets/images/red_circle_icon.svg',),
                                  const SizedBox(width: 3,),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                          ref.watch(homeScreenController).small,
                                          style: TextStyleWrapper.textStyle600(fontSize: !isPopup ? 15.sp : 18.sp,color: CeColors.blackColor)
                                      ),
                                      Text(
                                          'Down',
                                          style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.sp : 18.sp,color: CeColors.grayColor)
                                      )
                                    ],
                                  )
                                ],
                              ),
                            )
                          ],
                        )
                    ],
                  ),
                ),

              ],
            ),
          ),
        ));
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }
}

class ChartData {
  ChartData(this.x, this.y, [this.color]);
  final String x;
  final double y;
  final Color? color;
}