import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/transaction_progressbar.dart';
import 'package:ops360/Common_Widgets/web_segmented_controller1.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'custom_down_button.dart';

class BarChartPage extends StatefulWidget {
  final bool isCrossIcon;
  final double barHeight;
  final double barWidth;
  // final List<List<_ChartData>> chartData;
  final String lastUpdated;

  final MonthSummary monthSummary;
  final WeeklySummaries weeklySummaries;

  const BarChartPage({
    super.key,
    this.isCrossIcon = false,
    this.barHeight = 16,
    this.barWidth = 290,
    // required this.chartData,
    required this.lastUpdated,
    required this.monthSummary,
    required this.weeklySummaries,
  });

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<BarChartPage> {
  // late List<_ChartData> data;
  late TooltipBehavior _tooltip;
  int selectedIndex = 0;
  WeekModel? selectedWeek;
  List<WeekModel> weekList = [];
  List<WeekModel> getWeekList() {
    var list = <WeekModel>[];
    if (widget.weeklySummaries.week1.isNotEmpty) {
      list.add(WeekModel(label: "Week 1", week: widget.weeklySummaries.week1));
    }
    if (widget.weeklySummaries.week2.isNotEmpty) {
      list.add(WeekModel(label: "Week 2", week: widget.weeklySummaries.week2));
    }
    if (widget.weeklySummaries.week3.isNotEmpty) {
      list.add(WeekModel(label: "Week 3", week: widget.weeklySummaries.week3));
    }
    if (widget.weeklySummaries.week4.isNotEmpty) {
      list.add(WeekModel(label: "Week 4", week: widget.weeklySummaries.week4));
    }
    if (widget.weeklySummaries.week5.isNotEmpty) {
      list.add(WeekModel(label: "Week 5", week: widget.weeklySummaries.week5));
    }
    return list;
  }

  @override
  void initState() {
    weekList = getWeekList();
    selectedWeek = weekList.firstOrNull;

    _tooltip = TooltipBehavior(
      color: ColorWrapper.whiteColor,
      enable: true,
      canShowMarker: false,
      // Optionally hide marker
      tooltipPosition: TooltipPosition.auto,
      builder: (dynamic data, dynamic point, dynamic series, int pointIndex, int seriesIndex) {
        final chartData = data as _ChartData;
        return Material(
          color: Colors.transparent,
          child: IntrinsicWidth(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomPaint(
                  painter: _LeftArrowPainter(),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 3)],
                  ),
                  child: Text(
                    '${chartData.y}',
                    style: const TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<WebSegmentItem> segmentedItemList = [
      WebSegmentItem(title: "Month", count: 0, isBadge: false),
      WebSegmentItem(title: "Week", count: 0, isBadge: false)
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Target (MTD)",
              style: TextStyleWrapper.textStyle600(
                fontSize: widget.isCrossIcon ? 22 : 16,
                color: ColorWrapper.onLayerPrimary,
              ),
            ),
            if (widget.isCrossIcon)
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: SvgPicture.asset('assets/images/cross_icon.svg', height: 15, width: 15),
              ),
          ],
        ),
        const Gap(4),
        RichText(
          text: TextSpan(
            style: DefaultTextStyle.of(context).style,
            children: [
              TextSpan(
                text: 'Last Updated at: ',
                style: TextStyleWrapper.textStyle400(
                  fontSize: widget.isCrossIcon ? 16 : 14,
                  color: ColorWrapper.toastSubtleSubTextColor,
                ),
              ),
              TextSpan(
                text: widget.lastUpdated,
                style: TextStyleWrapper.textStyle400(
                  fontSize: widget.isCrossIcon! ? 16 : 14,
                  color: ColorWrapper.onLayerInteractive,
                ),
              ),
            ],
          ),
        ),
        const Gap(6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            WebSegmentControlWrapper1(
                children: segmentedItemList,
                index: selectedIndex,
                containerWidth: widget.isCrossIcon ? 136 : 64,
                height: widget.isCrossIcon ? 40 : 24,
                borderRadius: BorderRadius.circular(widget.isCrossIcon ? 8 : 3),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                titleTextStyle: widget.isCrossIcon ? TextStyleWrapper.textStyle400(fontSize: 16) : TextStyleWrapper.textStyle600(fontSize: 12),
                lineHeight: 0.8,
                onChange: (index) {
                  setState(() {
                    selectedIndex = index ?? 0;
                  });
                }),
            if (selectedIndex == 1 && weekList.isNotEmpty)
              CommonDropdownButton<WeekModel>(
                  width: widget.isCrossIcon ? 105 : 77,
                  height: widget.isCrossIcon ? 40 : 24,
                  items: weekList,
                  itemLabelBuilder: (item) => item.label,
                  selectedValue: selectedWeek,
                  onChanged: (val) => setState(() {
                        selectedWeek = val!;
                      }),
                  hintText: "Selected",
                  iconHeight: widget.isCrossIcon ? 7.5 : 6,
                  borderRadius: widget.isCrossIcon ? 8 : 4,
                  iconWidth: widget.isCrossIcon ? 13.75 : 6,
                  textStyle: TextStyleWrapper.textStyle400(fontSize: widget.isCrossIcon ? 16 : 12, color: ColorWrapper.onLayerPrimary)),
          ],
        ),
        if (selectedIndex == 0)
          Text("Current Progress:",
              style: widget.isCrossIcon
                  ? TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerTertiary)
                  : TextStyleWrapper.textStyle400(fontSize: 12, color: ColorWrapper.onLayerTertiary)),
        Gap(selectedIndex == 1
            ? widget.isCrossIcon
                ? 11
                : 10
            : !widget.isCrossIcon
                ? 12
                : 0),
        if (selectedIndex == 1) ...[
          if (weekList.isEmpty)
            const Expanded(child: Center(child: SmallCircularLoader()))
          else
            SizedBox(
              height: widget.isCrossIcon ? 110 : 78,
              child: SfCartesianChart(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  backgroundColor: Colors.transparent,
                  plotAreaBackgroundColor: Colors.transparent,
                  plotAreaBorderColor: Colors.transparent,
                  primaryXAxis: CategoryAxis(
                    axisLine: const AxisLine(width: 0, color: Colors.transparent),
                    majorGridLines: const MajorGridLines(width: 0),
                    majorTickLines: const MajorTickLines(size: 0, color: Colors.transparent),
                    labelPlacement: LabelPlacement.betweenTicks,
                    edgeLabelPlacement: EdgeLabelPlacement.none,
                    labelStyle: TextStyleWrapper.textStyle400(fontSize: widget.isCrossIcon ? 14 : 11, color: ColorWrapper.onLayerTertiary),
                  ),
                  primaryYAxis: NumericAxis(
                    labelStyle: TextStyleWrapper.textStyle400(fontSize: widget.isCrossIcon ? 14 : 10, color: ColorWrapper.onLayerTertiary),
                    maximumLabels: 0,
                    axisLine: const AxisLine(width: 0),
                    majorTickLines: const MajorTickLines(size: 0, color: Colors.transparent),
                    majorGridLines: MajorGridLines(
                      width: 0.8,
                      dashArray: const [4, 2],
                      color: Colors.grey.withValues(alpha: 0.5),
                    ),
                    plotBands: <PlotBand>[
                      PlotBand(
                        start: 8,
                        end: 8,
                        borderWidth: 0.8,
                        borderColor: Colors.grey.withValues(alpha: 0.5),
                        dashArray: const [4, 2],
                      ),
                    ],
                  ),
                  tooltipBehavior: _tooltip,
                  series: <CartesianSeries<_ChartData, String>>[
                    ColumnSeries<_ChartData, String>(
                        dataSource: selectedWeek?.week.map((e) => _ChartData(e.weekdayName, e.target.toDouble())).toList() ?? [],
                        xValueMapper: (_ChartData data, _) => data.x,
                        yValueMapper: (_ChartData data, _) => data.y,
                        width: 0.55,
                        borderRadius: const BorderRadius.all(Radius.circular(4)),
                        color: ColorWrapper.onLayerSuccess)
                  ]),
            ),
        ],
        //
        if (selectedIndex == 0)
          TransactionProgressBar(
              value: widget.monthSummary.achievedPercent, barHeight: widget.barHeight, barWidth: widget.barWidth, isCrossIcon: widget.isCrossIcon),
        if (selectedIndex == 1) ...[
          const Gap(2),
          Center(
            child: RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: [
                  TextSpan(
                    text: 'Weekly Transaction : ',
                    style: TextStyleWrapper.textStyle400(
                      fontSize: widget.isCrossIcon ? 16 : 11,
                      color: ColorWrapper.onLayerTertiary,
                    ),
                  ),
                  TextSpan(
                    text: widget.weeklySummaries.getWeeklyTransaction(selectedWeek?.week ?? []).toString(),
                    style: TextStyleWrapper.textStyle500(
                      fontSize: widget.isCrossIcon ? 16 : 11,
                      color: ColorWrapper.onLayerPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Gap(8),
        ],
      ],
    );
  }
}

class _LeftArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;

    final path = Path()
      ..moveTo(0, 8)
      ..lineTo(8, 4)
      ..lineTo(8, 12)
      ..close();

    canvas.drawShadow(path, Colors.black26, 2.0, true);
    canvas.drawPath(path, paint);
  }

  @override
  Size get size => const Size(8, 16); // Size of the arrow

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ChartData {
  _ChartData(this.x, this.y);

  final String x;
  final double y;
}

class WeekModel {
  String label;
  List<Week> week;

  WeekModel({
    required this.label,
    required this.week,
  });
}
