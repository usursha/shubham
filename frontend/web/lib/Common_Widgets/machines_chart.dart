import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/loaders.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class MachinesChartWidget extends StatelessWidget {
  final String title;
  final int assignedCount;
  final int operationalCount;
  final int downCount;
  final bool? isExpanded;
  final bool isLoading;

  const MachinesChartWidget(
      {super.key,
      required this.title,
      required this.assignedCount,
      required this.operationalCount,
      required this.downCount,
      this.isExpanded = true,
      this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isExpanded! && !isLoading) {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                contentPadding: EdgeInsets.zero,
                content: Container(
                  height: 294,
                  width: 524,
                  decoration: BoxDecoration(color: ColorWrapper.whiteColor, borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.only(top: 24, bottom: 16, right: 24, left: 24),
                  child: MachinesChartContent(
                    title: title,
                    assignedCount: assignedCount,
                    downCount: downCount,
                    operationalCount: operationalCount,
                    isExpanded: true,
                  ),
                ),
              );
            },
          );
        }
      },
      child: Container(
        height: 210,
        width: 308,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          color: ColorWrapper.whiteColor,
        ),
        padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isLoading)
              const Center(child: SmallCircularLoader())
            else
              MachinesChartContent(title: title, assignedCount: assignedCount, downCount: downCount, operationalCount: operationalCount)
          ],
        ),
      ),
    );
  }
}

class MachinesChartContent extends StatelessWidget {
  final String title;
  final int assignedCount;
  final int operationalCount;
  final int downCount;
  final bool? isExpanded;

  const MachinesChartContent(
      {super.key,
      required this.title,
      required this.assignedCount,
      required this.operationalCount,
      required this.downCount,
      this.isExpanded = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        /// Title
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyleWrapper.textStyle600(fontSize: isExpanded! ? 22 : 16, color: ColorWrapper.onLayerPrimary, letterSpacing: -0.23),
            ),
            if (isExpanded!)
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: SvgPicture.asset(
                  'assets/images/cross_icon.svg',
                  height: 15,
                  width: 15,
                ),
              ),
          ],
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: RichText(
            text: TextSpan(
              text: "Assigned : ",
              style: TextStyleWrapper.textStyle400(fontSize: isExpanded! ? 16 : 14, color: ColorWrapper.onLayerTertiary, letterSpacing: -0.08),
              children: [
                TextSpan(
                  text: "$assignedCount",
                  style: TextStyleWrapper.textStyle400(fontSize: isExpanded! ? 16 : 14, color: ColorWrapper.onLayerInteractive, letterSpacing: -0.08),
                ),
              ],
            ),
          ),
        ),

        Row(
          children: [
            Gap(isExpanded! ? 48 : 8),
            SizedBox(
              height: isExpanded! ? 180 : 120,
              width: isExpanded! ? 180 : 120,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: isExpanded! ? 56 : 32,
                  startDegreeOffset: 270,
                  sections: [
                    PieChartSectionData(
                      value: operationalCount.toDouble(),
                      color: ColorWrapper.chartIndigo,
                      radius: isExpanded! ? 28 : 16,
                      showTitle: false,
                      titleStyle: const TextStyle(fontSize: 0),
                      borderSide: BorderSide.none,
                    ),
                    PieChartSectionData(
                      value: downCount.toDouble(),
                      color: const Color(0XFFFA3434),
                      radius: isExpanded! ? 28 : 16,
                      showTitle: false,
                      titleStyle: const TextStyle(fontSize: 0),
                      borderSide: BorderSide.none,
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(width: 24),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLegendDot(color: ColorWrapper.chartIndigo, label: 'Operational', count: operationalCount),
                SizedBox(height: isExpanded! ? 20 : 8),
                _buildLegendDot(color: const Color(0XFFFA3434), label: 'Down', count: downCount),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLegendDot({
    required Color color,
    required String label,
    required int count,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: CircleAvatar(radius: 6.5, backgroundColor: color),
        ),
        const Gap(8),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$count",
              style: TextStyleWrapper.textStyle600(fontSize: isExpanded! ? 24 : 18, color: ColorWrapper.onLayerPrimary),
            ),
            Text(
              label,
              style: TextStyleWrapper.textStyle400(fontSize: isExpanded! ? 16 : 11, color: ColorWrapper.onLayerTertiary, letterSpacing: 0),
            ),
          ],
        ),
      ],
    );
  }
}
