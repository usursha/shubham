import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:ops360/Common_Widgets/barchart_garph.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_target_mtd_model.dart';

class BarChartMainPage1 extends StatelessWidget {
  final bool isEnabled;
  final MonthSummary? monthSummary;
  final WeeklySummaries? weeklySummaries;
  final bool isLoading;
  const BarChartMainPage1({super.key, this.isEnabled = false, required this.monthSummary, required this.weeklySummaries, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          if (!isEnabled) {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  contentPadding: EdgeInsets.zero,
                  content: Container(
                    height: 294,
                    width: 524,
                    decoration: BoxDecoration(
                      color: ColorWrapper.whiteColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.only(top: 24, bottom: 7, right: 24, left: 24),
                    child: StatefulBuilder(
                      builder: (context, setState) {
                        if (isLoading) {
                          return const Center(child: SmallCircularLoader());
                        }
                        return BarChartPage(
                          isCrossIcon: true,
                          barWidth: 488,
                          barHeight: 24,
                          lastUpdated: "",
                          monthSummary: monthSummary!,
                          weeklySummaries: weeklySummaries!,
                        );
                      },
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
          child: isLoading
              ? const Center(child: SmallCircularLoader())
              : BarChartPage(
                  lastUpdated: '',
                  monthSummary: monthSummary!,
                  weeklySummaries: weeklySummaries!,
                ),
        ));
  }
}
