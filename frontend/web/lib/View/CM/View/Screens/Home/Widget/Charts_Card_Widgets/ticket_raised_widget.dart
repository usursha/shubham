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
import 'package:syncfusion_flutter_charts/charts.dart';
import 'dart:ui' as ui;

class TicketRaisedsWidget extends ConsumerWidget {
  String? route;
  int breakDown;
  int service;
  int updated;

  //booleans
  bool isBreakDown = true;
  bool isService = false;
  bool isUpdated = false;
  bool isData = false;
  bool isLoader = false;

  TicketRaisedsWidget({
    super.key,
    this.route = "home",
    this.isData = false,
    this.isLoader = false,
    required this.breakDown,
    required this.service,
    required this.updated,
  });

  @override
  Widget build(BuildContext context, ref) {
    int multiplier = 1;
    // if (breakDown > 40 || service > 40 || updated > 40) {
    //   multiplier = 1;
    // } else if (breakDown > 20 || service > 20 || updated > 20) {
    //   multiplier = 4;
    // } else if (breakDown > 5 || service > 5 || updated > 5) {
    //   multiplier = 8;
    // } else {
    //   multiplier = 15;
    // }

    // breakDown = 47;
    // service = 58;
    // updated = 70;
    if (isLoader) {
      breakDown = 1;
      service = 1;
      updated = 1;
    }
    int total = breakDown + service + updated;
    double breakdownPer = (breakDown * 100) / total == 0 ? 1 : total.toDouble();
    double servicePer = (service * 100) / total == 0 ? 1 : total.toDouble();
    double updatedPer = (updated * 100) / total == 0 ? 1 : total.toDouble();

    int avgBigValue = 0;
    int compareValue = 0;
    if (breakdownPer >= servicePer && breakdownPer >= updatedPer) {
      avgBigValue = breakdownPer.toInt();
    } else if (servicePer >= breakdownPer && servicePer >= updatedPer) {
      avgBigValue = servicePer.toInt();
    } else {
      avgBigValue = updatedPer.toInt();
    }

    double brPer = (breakdownPer * 100) / avgBigValue;
    double serPer = (servicePer * 100) / avgBigValue;
    double upPer = (updatedPer * 100) / avgBigValue;

    if (breakDown >= service && breakDown >= updated) {
      compareValue = breakDown.toInt();
    } else if (service >= breakDown && service >= updated) {
      compareValue = service.toInt();
    } else {
      compareValue = updated.toInt();
    }

    final List<ChartData> chartData = [
      ChartData('BreakDown', breakDown.toDouble(), '$brPer%',
          const Color(0XFFFF4C4C)),
      ChartData(
          'Time Out', service.toDouble(), '$serPer%', const Color(0XFFFFC656)),
      ChartData(
          'Updated', updated.toDouble(), '$upPer%', const Color(0XFF23A36D)),
    ];

    List<Color> colors = <Color>[];

    if (compareValue == breakDown) {
      colors = [
        const Color(0xFFFF4C4C),
        const Color(0xFFCC3D3D),
        const Color(0xFF992E2E),
        const Color(0xFF802626),
        const Color(0xFF661E1E)
      ];
    } else if (compareValue == service) {
      colors = [
        const Color(0xFFFACD76),
        const Color(0xFFFDC85F),
        const Color(0xFFFFC656),
        const Color(0xFFCC962D),
        const Color(0xFFC2850F)
      ];
    } else {
      colors = [
        const Color(0xFF62F5B6),
        const Color(0xFF35CB8B),
        const Color(0xFF23A36D),
        const Color(0xFF388363),
        const Color(0xFF1A4F38)
      ];
    }

    final List<double> stops = <double>[
      0.2,
      0.4,
      0.6,
      0.8,
      1,
    ];

    return Expanded(
      child: ResponsiveSizer(
          context: context,
          builder: (c, s, t) {
            return Card(
              elevation: route == 'home' ? 4 : 2000,
              shadowColor: const Color(0xFFBBBBBB).withOpacity(0.17),
              child: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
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
                              "Manual Tickets Raised",
                              style: TextStyleWrapper.textStyle600(
                                  fontSize: 17.px,
                                  letterSpacing: -0.4.px,
                                  color: ColorWrapper.onLayerPrimary),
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
                                          'Total: ',
                                          style: GoogleFonts.lato(
                                            textStyle: TextStyle(
                                                fontSize: 13,
                                                fontWeight: AppSize.fw400,
                                                color: AppColor.greyLightColor,
                                                letterSpacing: -0.4.px),
                                          ),
                                        ),
                                        Text(
                                          '${breakDown + service + updated}',
                                          style: GoogleFonts.lato(
                                            textStyle: TextStyle(
                                              fontSize: 12,
                                              fontWeight: AppSize.fw600,
                                              letterSpacing: -0.4.px,
                                              color: route == 'home'
                                                  ? AppColor.redColor
                                                  : AppColor.redTextColor,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 15,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: SizedBox(
                                              // height: 120,
                                              child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              Container(
                                                height:
                                                    route == 'home' ? 120 : 200,
                                                width:
                                                    route == 'home' ? 120 : 200,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        color: const Color(
                                                            0xFFD9D9D9))),
                                              ),
                                              Container(
                                                height:
                                                    route == 'home' ? 80 : 150,
                                                width:
                                                    route == 'home' ? 80 : 150,
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        color: const Color(
                                                            0xFFD9D9D9))),
                                              ),
                                              SizedBox(
                                                height:
                                                    route == 'home' ? 100 : 170,
                                                child: SfCircularChart(
                                                    margin:
                                                        const EdgeInsets.all(0),
                                                    enableMultiSelection: true,
                                                    palette: const <Color>[
                                                      Color(0XFFFF4C4C),
                                                      Color(0XFFFFC656),
                                                      Color(0XFF23A36D)
                                                    ],
                                                    series: <CircularSeries>[
                                                      // Render pie chart
                                                      PieSeries<ChartData,
                                                              String>(
                                                          pointShaderMapper:
                                                              (datum, index,
                                                                  color, rect) {
                                                            if (chartData[index]
                                                                    .y ==
                                                                compareValue) {
                                                              if (index == 2) {
                                                                return ui
                                                                        .Gradient
                                                                    .linear(
                                                                        rect.bottomLeft,
                                                                        rect.topLeft,
                                                                        colors,
                                                                        stops);
                                                              } else if (index ==
                                                                  1) {
                                                                return ui
                                                                        .Gradient
                                                                    .linear(
                                                                        rect.bottomRight,
                                                                        rect.bottomLeft,
                                                                        colors,
                                                                        stops);
                                                              } else {
                                                                return ui
                                                                        .Gradient
                                                                    .linear(
                                                                        rect.topRight,
                                                                        rect.bottomRight,
                                                                        colors,
                                                                        stops);
                                                              }
                                                            } else {
                                                              return ui.Gradient
                                                                  .linear(
                                                                      rect.center,
                                                                      rect.center,
                                                                      [color],
                                                                      [1]);
                                                            }
                                                          },
                                                          dataSource: chartData,
                                                          pointRadiusMapper:
                                                              (ChartData data,
                                                                      _) =>
                                                                  data.size,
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
                                                    ]),
                                              ),
                                            ],
                                          )),
                                        ),

                                        // if (route == 'popup')
                                        Expanded(
                                          flex: 1,
                                          child: Column(
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  showBreakDown();
                                                },
                                                child: customeText(
                                                    Color(0XFFFF4C4C),
                                                    '$breakDown',
                                                    'Breakdown',
                                                    route!),
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  showService();
                                                },
                                                child: customeText(
                                                    Color(0XFFFFC656),
                                                    '$service',
                                                    'Timed Out',
                                                    route!),
                                              ),
                                              InkWell(
                                                onTap: () {
                                                  showUpdated();
                                                },
                                                child: customeText(
                                                    Color(0XFF23A36D),
                                                    '$updated',
                                                    'Updated',
                                                    route!),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      crossAxisAlignment: route == 'home'
                                          ? CrossAxisAlignment.end
                                          : CrossAxisAlignment
                                              .start, //start was there
                                      mainAxisAlignment: route == 'home'
                                          ? MainAxisAlignment.end
                                          : MainAxisAlignment
                                              .start, //start was there
                                      children: [
                                        if (route == 'popup')
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              // Text(
                                              //   "BreakDown Ticket Details",
                                              //   style: TextStyle(
                                              //       fontWeight: FontWeight.w600,
                                              //       fontSize: 16,
                                              //       color: Color(0xFF4D4D4D)),
                                              // ),
                                              // SizedBox(
                                              //   height: 10,
                                              // ),
                                              // ListView.builder(
                                              //     itemCount: 5,
                                              //     shrinkWrap: true,
                                              //     physics: NeverScrollableScrollPhysics(),
                                              //     itemBuilder: (BuildContext context, int index){
                                              //       return subCategoryRow(color: Color(0xFFD33D3D), count: 8, name: "No Transactions");
                                              //     }),

                                              // Wrap(
                                              //   // alignment: WrapAlignment.start,
                                              //   // runSpacing: 5,
                                              //   children: [
                                              //     subCategoryRow(
                                              //         color: Color(0xFFD33D3D),
                                              //         count: 8,
                                              //         name: "No Transactions"),
                                              //     subCategoryRow(
                                              //         color: Color(0xFFD33D3D),
                                              //         count: 8,
                                              //         name: "Supervisory"),
                                              //     subCategoryRow(
                                              //         color: Color(0xFFD33D3D),
                                              //         count: 8,
                                              //         name: "Hardware Faults"),
                                              //     subCategoryRow(
                                              //         color: Color(0xFFD33D3D),
                                              //         count: 8,
                                              //         name: "Cash"),
                                              //     // subCategoryRow(color: Color(0xFFD33D3D), count: 8, name: "Communication"),
                                              //   ],
                                              // )
                                              // Expanded(child: Container()),
                                              // Expanded(child: Container()),

                                              //add List of ticket types here
                                              // ElevatedButton(
                                              //   onPressed: () {
                                              //     Navigator.pop(context);
                                              //     ref.watch(sideBarController).openIndex = 10;
                                              //
                                              //     ref.watch(sideBarController).expOpen = 10;
                                              //
                                              //     ref.watch(sideBarController).notifyListeners();
                                              //     // navState!.pushNamed(ViewRaisedTicketsScreen.route);
                                              //   },
                                              //   style: ElevatedButton.styleFrom(
                                              //     // maximumSize: const Size(100, 50),
                                              //     backgroundColor: Colors.red,
                                              //     shape: RoundedRectangleBorder(
                                              //       borderRadius: BorderRadius.circular(5.0),
                                              //     ),
                                              //   ),
                                              //   child: Container(
                                              //     padding:
                                              //     const EdgeInsets.only(top: 12, bottom: 12),
                                              //     child: const Center(
                                              //         child: Text(
                                              //           "View raised ticket",
                                              //           style: TextStyle(color: Colors.white),
                                              //         )),
                                              //   ),
                                              // ),
                                            ],
                                          ),
                                        if (route == 'home')
                                          GestureDetector(
                                            onTap: () {
                                              DialogUtils
                                                  .showTicketRaisedsDialouge(
                                                      context,
                                                      breakDown,
                                                      service,
                                                      updated);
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
                  overflow: TextOverflow.ellipsis,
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
                  overflow: TextOverflow.ellipsis,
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

  void showBreakDown() {
    isBreakDown = true;
    isService = false;
    isUpdated = false;
  }

  void showService() {
    isBreakDown = false;
    isService = true;
    isUpdated = false;
  }

  void showUpdated() {
    isBreakDown = false;
    isService = false;
    isUpdated = true;
  }

  subCategoryRow(
      {required Color color, required int count, required String name}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 18,
          width: 18,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.all(
              Radius.circular(5),
            ),
          ),
        ),
        SizedBox(
          width: 5,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: GoogleFonts.lato(
                textStyle: const TextStyle(
                  // fontSize: 17,
                  // fontWeight: AppSize.fw600,
                  color: Color(0xFF737373),
                ),
              ),
            ),
            // TextStyle(color: Color(0xFF737373), ), ),
            Text(
              '$count',
              style: TextStyle(
                  fontWeight: FontWeight.w500, overflow: TextOverflow.ellipsis),
            )
          ],
        ),
        SizedBox(
          width: 5,
        )
      ],
    );
  }
}

class ChartData {
  ChartData(this.x, this.y, this.size, this.color);
  final String x;
  final double y;
  final String size;
  final Color color;
}
