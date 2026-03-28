import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';
import 'package:ops360/Utils/dialog_utils.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../../../../Utils/utils.dart';

class NumberOfCeWidget extends ConsumerWidget {
  String? route;
  int active;
  int inactive;
  bool isData = false;
  bool isLoader = false;

  NumberOfCeWidget(
      {super.key,
      this.isLoader = false,
      this.isData = false,
      this.route = "home",
      required this.active,
      required this.inactive});

  @override
  Widget build(BuildContext context, ref) {
    final List<ChartData> chartData = [
      ChartData('Active', active.toDouble(),
          Utils.mixColors(Color(0XFF65B858), Color(0XFF3C8F2F), 0.9)),
      ChartData('Inactive', inactive.toDouble(),
          Utils.mixColors(Color(0XFFFF4C4C), Color(0XFFD63D3D), 0.9)),
    ];
    return Expanded(
      child: ResponsiveSizer(
          context: context,
          builder: (c, s, t) {
            return Card(
              elevation: route == 'home' ? 4 : 2000,
              shadowColor: Colors.black,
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
                            child: Text("Number of CEs",
                                style: TextStyleWrapper.textStyle600(
                                    fontSize: 17.px,
                                    color: ColorWrapper.onLayerPrimary)),
                          ),
                          route != 'home'
                              ? InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Icon(Icons.close))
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
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Total: ',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: AppSize.fw400,
                                              color: AppColor.blackColor,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          '${active + inactive}',
                                          style: GoogleFonts.lato(
                                            textStyle: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: AppSize.fw600,
                                              color: AppColor.redDarkColor,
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
                                          child: Container(
                                            // color: Colors.red,
                                            child: Container(
                                                height:
                                                    route == 'home' ? 120 : 240,
                                                child: SfCircularChart(
                                                    margin: EdgeInsets.all(0),
                                                    series: <CircularSeries>[
                                                      DoughnutSeries<ChartData,
                                                              String>(
                                                          dataSource: chartData,
                                                          xValueMapper:
                                                              (ChartData data,
                                                                      _) =>
                                                                  data.x,
                                                          yValueMapper:
                                                              (ChartData data,
                                                                      _) =>
                                                                  data.y,
                                                          pointColorMapper:
                                                              (ChartData data,
                                                                      _) =>
                                                                  data.color,
                                                          innerRadius: '60%',
                                                          // Radius of doughnut
                                                          radius: '80%')
                                                    ])),
                                          ),
                                        ),
                                        // if (route == 'popup')
                                        Expanded(
                                          flex: 1,
                                          child: Column(
                                            children: [
                                              customeText(
                                                  Utils.mixColors(
                                                      Color(0XFF65B858),
                                                      Color(0XFF3C8F2F),
                                                      0.9),
                                                  '$active',
                                                  'Present',
                                                  route!),
                                              customeText(
                                                  Utils.mixColors(
                                                      Color(0XFFFF4C4C),
                                                      Color(0XFFD63D3D),
                                                      0.9),
                                                  '$inactive',
                                                  'On Leave',
                                                  route!),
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
                                              DialogUtils
                                                  .showNumberOfCeWidgetDialouge(
                                                      context,
                                                      active,
                                                      inactive);
                                            },
                                            child: const SizedBox(
                                              width: 32,
                                              height: 32,
                                              child: Image(
                                                width: 32,
                                                height: 32,
                                                image: Svg(
                                                    'assets/images/more.svg'),
                                              ),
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
