import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/dialog_utils.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

import '../../../../../../../Utils/utils.dart';

class CurrentUpTimeWidget extends ConsumerWidget {
  String? route;
  double percentage;
  String upTime;
  int atmCount;
  bool isData;
  bool isLoader;
  CurrentUpTimeWidget(
      {super.key,
      this.route = "home",
      required this.percentage,
      required this.upTime,
      this.isData = false,
      this.isLoader = false,
      required this.atmCount});

  @override
  Widget build(BuildContext context, ref) {
    final gredientColor =
        Utils.mixColors(Color(0XFF65B858), Color(0XFF3C8F2F), 1);
    return Expanded(
      child: ResponsiveSizer(
          context: context,
          builder: (c, s, t) {
            return Card(
              elevation: route == 'home' ? 4 : 2000,
              //elevation: 4,
              shadowColor: const Color(0xFFBBBBBB).withOpacity(0.17),
              child: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                        bottomRight: Radius.zero
                        //Radius.circular(8),
                        ),
                    color: Colors.white),
                child: Padding(
                  padding: route == 'home'
                      ? const EdgeInsets.all(8.0)
                      : EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text("MTD Uptime %",
                                style: TextStyleWrapper.textStyle600(
                                    fontSize: 17.px,
                                    letterSpacing: -0.4.px,
                                    color: ColorWrapper.onLayerPrimary)),
                          ),
                          route != 'home'
                              ? InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Icon(Icons.close,
                                      color: AppColor.redColor))
                              : Container(),
                        ],
                      ),
                      isLoader
                          ? const SizedBox(
                              height: 180,
                              child: Center(child: SmallCircularLoader()))
                          : isData
                              ? const SizedBox(
                                  height: 180, child: NoDataFoundWidget())
                              : Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          upTime == ''
                                              ? ''
                                              : 'Last Updated at: ',
                                          style: GoogleFonts.lato(
                                            textStyle: TextStyle(
                                                fontSize: 13.px,
                                                fontWeight: AppSize.fw400,
                                                color: AppColor.greyLightColor,
                                                letterSpacing: -0.4.px),
                                          ),
                                        ),
                                        Flexible(
                                            child: Text(
                                          upTime,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.lato(
                                            textStyle: TextStyle(
                                                fontSize: 13.px,
                                                fontWeight: AppSize.fw600,
                                                color: route == 'home'
                                                    ? AppColor.redColor
                                                    : AppColor.redTextColor,
                                                letterSpacing: -0.4.px),
                                          ),
                                        )),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 15,
                                    ),
                                    SizedBox(
                                      height: route == 'home' ? 120 : 200,
                                      child: SfRadialGauge(
                                        axes: <RadialAxis>[
                                          RadialAxis(
                                            showLabels: false,
                                            showTicks: false,
                                            startAngle: 270,
                                            endAngle: 270,
                                            minimum: 0,
                                            maximum: 100,
                                            radiusFactor: 0.90,
                                            axisLineStyle: const AxisLineStyle(
                                                color: Color.fromRGBO(
                                                    106, 110, 246, 0.2),
                                                thicknessUnit:
                                                    GaugeSizeUnit.factor,
                                                thickness: 0.35),
                                            pointers: <GaugePointer>[
                                              RangePointer(
                                                value: percentage,
                                                cornerStyle:
                                                    CornerStyle.bothCurve,
                                                enableAnimation: true,
                                                animationDuration: 1200,
                                                animationType:
                                                    AnimationType.ease,
                                                sizeUnit: GaugeSizeUnit.factor,
                                                color: gredientColor,
                                                width: 0.35,
                                              ),
                                            ],
                                            annotations: <GaugeAnnotation>[
                                              GaugeAnnotation(
                                                  angle: 0,
                                                  positionFactor: 0.0,
                                                  widget: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: <Widget>[
                                                      Center(
                                                        child: Text(
                                                          '$percentage %',
                                                          style:
                                                              GoogleFonts.lato(
                                                            textStyle:
                                                                TextStyle(
                                                              fontSize: route ==
                                                                      'home'
                                                                  ? 17
                                                                  : 30,
                                                              fontWeight:
                                                                  route ==
                                                                          'home'
                                                                      ? AppSize
                                                                          .fw600
                                                                      : AppSize
                                                                          .fw700,
                                                              color: AppColor
                                                                  .blackColor,
                                                            ),
                                                          ),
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
                                      crossAxisAlignment: route == 'home'
                                          ? CrossAxisAlignment.end
                                          : CrossAxisAlignment.start,
                                      mainAxisAlignment: route == 'home'
                                          ? MainAxisAlignment.end
                                          : MainAxisAlignment.start,
                                      children: [
                                        if (route == 'popup')
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const SizedBox(
                                                  height: 30,
                                                ),
                                                Text(
                                                  atmCount == 0
                                                      ? ''
                                                      : 'Based on $atmCount machines',
                                                  style: GoogleFonts.lato(
                                                    textStyle: TextStyle(
                                                      fontSize: 20.px,
                                                      letterSpacing: -0.4,
                                                      fontWeight: AppSize.fw600,
                                                      color: AppColor
                                                          .greySubtitleColor,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 4,
                                                ),
                                                Text(
                                                  "Showing the month-to-date uptime of the assigned machines",
                                                  style: GoogleFonts.lato(
                                                    textStyle: TextStyle(
                                                      fontSize: 15.px,
                                                      letterSpacing: -0.4,
                                                      fontWeight: AppSize.fw400,
                                                      color: AppColor
                                                          .greyLightColor,
                                                    ),
                                                  ),
                                                ),
                                                // Row(
                                                //   children: [
                                                //     Expanded(
                                                //       child: Text(
                                                //         ' ',
                                                //         style: GoogleFonts.lato(
                                                //           textStyle:
                                                //           const TextStyle(
                                                //             fontSize: 17,
                                                //             fontWeight:
                                                //             AppSize.fw400,
                                                //             color: Color(
                                                //                 0XFF737373),
                                                //           ),
                                                //         ),
                                                //       ),
                                                //     ),
                                                //   ],
                                                // ),
                                              ],
                                            ),
                                          ),
                                        if (route == 'home')
                                          GestureDetector(
                                            onTap: () {
                                              DialogUtils
                                                  .showCurrentUptimeDialouge(
                                                      context,
                                                      upTime,
                                                      percentage,
                                                      atmCount);
                                            },
                                            child: SizedBox(
                                              width: 32,
                                              height: 32,
                                              // child: Image(
                                              //   width: 32,
                                              //   height: 32,
                                              //   image: Svg(
                                              //       'assets/images/more.svg'),
                                              // ),
                                              child: SvgPicture.asset(
                                                  "assets/images/more.svg"),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                    ],
                  ),
                ),
              ),
            );
          }),
    );
  }
}
