import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/utils/utils.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/home_screen_controller.dart';
import 'package:ceworkflow/packages/sampati/controller/targeted_mtd_card_controller.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../../../../../Controllers/telemetry/telemetry_controller.dart';
import '../../../../../models/telemetry/telemetry_model.dart';

class CurrentUpTimeWidget extends ConsumerWidget {
  bool isPopup;
  CurrentUpTimeWidget({super.key, this.isPopup = false});

  @override
  Widget build(BuildContext context, ref) {
    final dashboardScreenLtResponse = ref.watch(languageProvider).dashboardScreenLtResponse;
    return Expanded(
        child: InkWell(
          onTap: ()
          {
            ref.read(telemetryServiceController).collectEvent(CollectEvents(
                screen: "HomeScreen",
                action: "Mtd upTime card clicked"
            ));
            if(!isPopup)
            {
              DialogUtils.showCurrentUptimeDialouge(context);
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
            child: Padding(
              padding: !isPopup ? const EdgeInsets.all(8.0) : EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardMtdUptime, 'MTD Uptime')}',
                          style: TextStyleWrapper.textStyle500(fontSize: !isPopup ? 17.sp : 22.sp,)
                        ),
                      ),
                      isPopup ?
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.close,color: CeColors.redColor,)) :
                      Container(),
                    ],
                  ),
                  (ref
                      .watch(
                      targetedMtdCardSampatiController)
                      .dashboardSampatiResponse !=
                      null &&
                      ref
                          .watch(
                          targetedMtdCardSampatiController)
                          .dashboardSampatiResponse!
                          .data !=
                          null) ?
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                            TextSpan(
                                text:'${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardLastUpdateAt, 'Update at')}: ',
                                style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.5.sp : 18.sp,color: CeColors.grayColor),
                                children: <InlineSpan>[
                                  TextSpan(
                                    text: '${ref.watch(homeScreenController).homeScreenResponse == null || ref.watch(homeScreenController).homeScreenResponse!.currentUptime == null ? "" : ref.watch(homeScreenController).homeScreenResponse!.currentUptime!.lastUpdated!}',
                                    // text: 'Today 12:00 AM',
                                      style: TextStyleWrapper.textStyle400(fontSize: !isPopup ? 14.5.sp : 18.sp,color: CeColors.redColor)
                                  )
                                ]
                            )
                        ),

                        SizedBox(
                          height: 8,
                        ),

                        Container(
                          height: !isPopup ? 80 : 200,
                          child: SfRadialGauge(
                            axes: <RadialAxis>[
                              RadialAxis(
                                showLabels: false,
                                showTicks: false,
                                startAngle: 270,
                                endAngle: 270,
                                minimum: 0,
                                maximum: 100,
                                radiusFactor: 1,
                                axisLineStyle: AxisLineStyle(
                                    color: Color(0xFFD9D9D9),
                                    thicknessUnit: GaugeSizeUnit.factor,
                                    thickness: 0.3),
                                pointers: <GaugePointer>[
                                  RangePointer(
                                      value: ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse != null
                                          ? ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse!.data!.actualData!.actualUpTime != null
                                          ? ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse!.data!.actualData!.actualUpTime ?? 0
                                          : 0
                                          : 0,
                                      cornerStyle: CornerStyle.bothCurve,
                                      enableAnimation: true,
                                      animationDuration: 1200,
                                      animationType: AnimationType.ease,
                                      sizeUnit: GaugeSizeUnit.factor,
                                      gradient: SweepGradient(
                                        colors: [Color(0xFF65B858), Color(0xFF3C8F2F)],
                                        // endAngle: 200,
                                        // startAngle: 0,
                                        // tileMode: TileMode.decal
                                      ),
                                      color: const Color(0xFF65B858),
                                      width: 0.3),
                                ],
                                annotations: <GaugeAnnotation>[
                                  GaugeAnnotation(
                                      angle: 0,
                                      positionFactor: 0,
                                      widget: Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: <Widget>[
                                          Container(
                                            child: Text(
                                              '${ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse != null ? ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse!.data!.actualData!.actualUpTime != null ? ref.watch(targetedMtdCardSampatiController).dashboardSampatiResponse!.data!.actualData!.actualUpTime : 0 : 0}%',
                                              style: TextStyleWrapper.textStyle600(fontSize: !isPopup ? 15.sp : 20.sp)
                                            ),
                                          ),
                                        ],
                                      )),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          crossAxisAlignment: !isPopup
                              ? CrossAxisAlignment.end
                              : CrossAxisAlignment.start,
                          mainAxisAlignment: !isPopup
                              ? MainAxisAlignment.end
                              : MainAxisAlignment.start,
                          children: [
                            if (isPopup)
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    'Based on ${ref.watch(homeScreenController).homeScreenResponse?.currentUptime?.atmCount ?? ''} ${getDashLang(dashboardScreenLtResponse, dashboardScreenLtResponse?.dashboardMachines, 'machines')}',
                                    style: GoogleFonts.lato(
                                      textStyle: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: AppSize.fw600,
                                        color: AppColor.blackColor,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${ref.watch(homeScreenController).homeScreenResponse?.currentUptime?.remarks ?? ''}',
                                    style: GoogleFonts.lato(
                                      textStyle: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: AppSize.fw400,
                                        color: Color(0XFF737373),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            // if (!isPopup)
                            //   InkWell(
                            //     onTap: () {
                            //       DialogUtils.showCurrentUptimeDialouge(context);
                            //     },
                            //     child: Image(
                            //       width: 32,
                            //       height: 32,
                            //       image: Svg('assets/images/login/expand.svg'),
                            //     ),
                            //   ),
                          ],
                        ),
                      ],
                    ),
                  ) :
                  Expanded(child: SmallCircularLoader()),

                ],
              ),
            ),
          ),
        ));
  }

  String getDashLang(dashboardScreenLtResponse, dyStr, stStr) {
    return "${dashboardScreenLtResponse != null ? dyStr ?? stStr : stStr}";
  }

  String formatDate(String dateStr) {
    if (dateStr.isNotEmpty) {
      DateTime dateTime = DateTime.parse(dateStr);
      DateFormat formatter = DateFormat('h:mm a');
      return formatter.format(dateTime);
    }

    return "";
  }
}
