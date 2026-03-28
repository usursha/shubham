import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/core/app_bloc_builder.dart';
import 'package:monitoring/features/home/domain/entities/login_history_extension.dart';
import 'package:monitoring/features/home/presentation/manager/login_history/login_history_cubit.dart';
import 'package:monitoring/features/home/presentation/widgets/decorated_container.dart';
import 'package:monitoring/features/login/presentation/pages/login.dart';

class CELoginHistoryChart extends StatelessWidget {
  final LoginHistoryCubit cubit;
  const CELoginHistoryChart({
    super.key,
    required this.cubit,
  });

  OutlineInputBorder get dropdownBorder => OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      );

  @override
  Widget build(BuildContext context) {
    return DecoratedContainer(
      child: AppBlocBuilder<LoginHistoryCubit, LoginHistoryState>(
        bloc: cubit,
        onSuccess: (context, state) {
          print(" login history data ${state.loginHistory}");
          return Column(
            children: [
              // Title
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      flex: 2,
                      child: Text(
                        "Login History ",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Expanded(
                      child: ValueListenableBuilder(
                          valueListenable: cubit.selectedTime,
                          builder: (context, selectedTimeValue, child) {
                            return DropdownButtonFormField(
                              dropdownColor: CustomColors.whiteColor,
                              isDense: true,
                              decoration: InputDecoration(
                                  border: dropdownBorder,
                                  enabledBorder: dropdownBorder,
                                  focusedBorder: dropdownBorder,
                                  errorBorder: dropdownBorder),
                              value: selectedTimeValue,
                              items: cubit.timeSlots.value
                                  .map((({String val, String val24}) timeslot) {
                                return DropdownMenuItem<
                                    ({String val, String val24})>(
                                  value: timeslot,
                                  child: Text(timeslot.val),
                                );
                              }).toList(),
                              onChanged: (newTime) {
                                cubit.selectedTime.value = newTime;
                                cubit.get7daysLoginHistory();
                              },
                            );
                          }),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // Line Chart
              SizedBox(
                height: context.heightPct(0.23),
                width: context.widthPct(context.isLandscape ? 0.25 : 0.60),
                child: LineChart(
                  LineChartData(
                    minY: 0,
                    maxY: state.highestUserCount().toDouble(),
                    lineTouchData: LineTouchData(
                        touchTooltipData: LineTouchTooltipData(
                          tooltipRoundedRadius: 12,
                          tooltipBgColor: CustomColors.backgroundColor,
                          getTooltipItems: (List<LineBarSpot> touchedSpots) {
                            return touchedSpots.map((LineBarSpot touchedSpot) {
                              print("Touchspot data ${touchedSpot.toString()}");
                              // print("Some data ${touchedSpot.}");
                              return LineTooltipItem(
                                touchedSpot.y.toString(),
                                TextStyle(
                                  color: touchedSpot.bar.color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              );
                            }).toList();
                          },
                        ),
                        touchSpotThreshold: 3,
                        distanceCalculator:
                            (Offset touchPoint, Offset spotPixelCoordinates) =>
                                (touchPoint - spotPixelCoordinates).distance,
                        getTouchedSpotIndicator: (barData, indicators) {
                          // print("bar data $barData");
                          return indicators
                              .map(
                                  (int index) => const TouchedSpotIndicatorData(
                                        FlLine(color: Colors.transparent),
                                        FlDotData(show: false),
                                      ))
                              .toList();
                        }),
                    gridData: const FlGridData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                          sideTitles: SideTitles(
                              interval: 10,
                              reservedSize: 30,
                              showTitles: true)),
                      rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, _) {
                              final date = state.loginHistory!.first
                                  .historyReversed[value.toInt()].date;

                              var res = DateFormat('dd/MM/yyyy').parse(date);
                              // print(
                              //     "bottom tile value $value - Date =  $date - time = $res");
                              return Transform.rotate(
                                angle: -45 * 3.14 / 180,
                                child: Text('${res.day}/${res.month}'),
                              );
                            },
                            interval: 1),
                      ),
                    ),
                    borderData: FlBorderData(
                      show: true,
                      border: const Border(
                          left: BorderSide(color: Colors.black),
                          bottom: BorderSide(color: Colors.black)),
                    ),
                    lineBarsData: [
                      ...state.loginHistory!
                          .map<LineChartBarData>((e) => LineChartBarData(
                                preventCurveOverShooting: true,
                                spots: List.generate(
                                  e.history.length,
                                  (index) => FlSpot(
                                      index.toDouble(),
                                      e.historyReversed[index].count
                                          .toDouble()),
                                ),
                                isCurved: true,
                                color: e.color,
                                showingIndicators: List.generate(
                                  e.history.length,
                                  (index) => index,
                                ),
                                belowBarData: BarAreaData(show: false),
                              )),
                      ...state.loginHistory!
                          .map<LineChartBarData>((e) => LineChartBarData(
                                spots: List.generate(
                                  e.history.length,
                                  (index) => FlSpot(index.toDouble(),
                                      e.highestUserLoginCount.toDouble()),
                                ),
                                isStepLineChart: true,
                                dotData: const FlDotData(show: false),
                                isCurved: true,
                                color: e.maxCountColor,
                                belowBarData: BarAreaData(show: false),
                              )),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
