import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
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
import 'package:ops360/View/CM/View/Screens/all_atm_list/all_atm_list_screen.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../../cm_dashboard_screen.dart';

class MachinesWidget extends ConsumerWidget {
  String? route;
  int upMachines;
  int downMachines;
  bool isData;
  bool isLoader;
  MachinesWidget(
      {super.key,
      this.isLoader = false,
      this.isData = false,
      this.route = "home",
      required this.upMachines,
      required this.downMachines});

  @override
  Widget build(BuildContext context, ref) {
    final List<ChartData> chartData = [
      ChartData('David', upMachines.toDouble(), Color(0XFF4C6FFF)),
      ChartData('Steve', downMachines.toDouble(), Color(0XFFD9160B)),
    ];
    return Expanded(
      child: ResponsiveSizer(
          context: context,
          builder: (c, s, t) {
            return Card(
              elevation: route == 'home' ? 4 : 2000,
              // elevation: 4,
              shadowColor: const Color(0xFFBBBBBB).withOpacity(0.17),
              //shadowColor: Colors.black,
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8.px),
                        bottomLeft: Radius.circular(8.px),
                        topRight: Radius.circular(8.px),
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
                            child: Text(
                              "Machines",
                              // style: TextStyleWrapper.textStyle600
                              //   (
                              //     fontSize: 17.px,
                              //     letterSpacing: -0.4.px,
                              //     color: ColorWrapper.onLayerPrimary)
                              style: GoogleFonts.lato(
                                  fontSize: 17.px,
                                  letterSpacing: -0.4.px,
                                  color: ColorWrapper.onLayerPrimary,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                          route != 'home'
                              ? InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Icon(
                                    Icons.close,
                                    color: AppColor.redColor,
                                  ))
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
                                          'Assigned machines: ',
                                          style: GoogleFonts.lato(
                                            textStyle: TextStyle(
                                                fontSize: 13,
                                                fontWeight: AppSize.fw400,
                                                color: AppColor.greyLightColor,
                                                letterSpacing: -0.4.px),
                                          ),
                                        ),
                                        Text(
                                          (upMachines + downMachines)
                                              .toString(),
                                          style: GoogleFonts.lato(
                                            textStyle: TextStyle(
                                              fontSize: 12,
                                              letterSpacing: -0.4.px,
                                              fontWeight: AppSize.fw600,
                                              color: route == 'home'
                                                  ? AppColor.redColor
                                                  : AppColor.redTextColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 16,
                                    ),
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          //flex: 2,
                                          child: Container(
                                            // color: Colors.red,
                                            child: Container(
                                                height:
                                                    route == 'home' ? 120 : 200,
                                                child: SfCircularChart(
                                                    margin:
                                                        const EdgeInsets.all(0),
                                                    series: <CircularSeries>[
                                                      // Render pie chart
                                                      PieSeries<ChartData,
                                                              String>(
                                                          dataSource: chartData,
                                                          pointColorMapper:
                                                              (ChartData data,
                                                                      _) =>
                                                                  data.color,
                                                          xValueMapper:
                                                              (ChartData data,
                                                                      _) =>
                                                                  data.x,
                                                          yValueMapper:
                                                              (ChartData data,
                                                                      _) =>
                                                                  data.y)
                                                    ])),
                                          ),
                                        ),
                                        // if (route == 'popup')
                                        if (route == 'home')
                                          SizedBox(
                                            width: 38,
                                          ),
                                        if (route == 'popup')
                                          SizedBox(
                                            width: 40,
                                          ),

                                        Expanded(
                                          //flex: 0.5,
                                          child: Column(
                                            children: [
                                              InkWell(
                                                  onTap: () {
                                                    // Navigator.of(context)
                                                    //     .push(MaterialPageRoute(builder: (context) => const IndexOfATM(upOrDown: "UP",)));
                                                  },
                                                  child: customeText(
                                                      Color(0XFF4C6FFF),
                                                      '$upMachines',
                                                      'UP',
                                                      route!)),
                                              InkWell(
                                                  onTap: () {
                                                    // Navigator.of(context)
                                                    //     .push(MaterialPageRoute(builder: (context) => const IndexOfATM(upOrDown: "Down",)));
                                                  },
                                                  child: customeText(
                                                      Color(0XFFD9160B),
                                                      '$downMachines',
                                                      'Down',
                                                      route!)),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      crossAxisAlignment: route == 'home'
                                          ? CrossAxisAlignment.end
                                          : CrossAxisAlignment.start,
                                      mainAxisAlignment: route == 'home'
                                          ? MainAxisAlignment.end
                                          : MainAxisAlignment.start,
                                      children: [
                                        if (route == 'home')
                                          GestureDetector(
                                            onTap: () {
                                              DialogUtils.showMachinesDialouge(
                                                  context,
                                                  upMachines,
                                                  downMachines);
                                            },
                                            child: SizedBox(
                                              width: 32,
                                              height: 32,
                                              // child: Image(
                                              //   width: 32,
                                              //   height: 32,
                                              //   image: Svg('assets/images/more.svg'),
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

  Widget customeText(Color color, String title, String subtitle, String route) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 5,
            ),
            Icon(
              Icons.circle,
              color: color,
              size: 12,
            ),
          ],
        ),
        const SizedBox(
          width: 5,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  fontSize: route == 'home' ? 15 : 17,
                  fontWeight: AppSize.fw600,
                  color: AppColor.blackColor,
                ),
              ),
            ),
            Text(
              subtitle,
              style: GoogleFonts.lato(
                textStyle: TextStyle(
                  fontSize: route == 'home' ? 11 : 15,
                  fontWeight: AppSize.fw400,
                  color: AppColor.greyDarkColor,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class ChartData {
  ChartData(this.x, this.y, this.color);
  final String x;
  final double y;
  final Color color;
}
