import 'package:fl_chart/fl_chart.dart';
import 'package:monitoring/common_libs.dart';
import 'package:monitoring/features/home/presentation/widgets/decorated_container.dart';

class ApiMonitoringChart extends StatelessWidget {
  final List<(DateTime, double)>? bitcoinPriceHistory;
  const ApiMonitoringChart({super.key, this.bitcoinPriceHistory});

  @override
  Widget build(BuildContext context) {
    const leftReservedSize = 52.0;
    return DecoratedContainer(
      child: Column(
        spacing: 16,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              return width >= 380
                  ? const Row(
                      children: [
                        SizedBox(width: leftReservedSize),
                        _ChartTitle(),
                        Spacer(),
                      ],
                    )
                  : const Column(
                      children: [
                        _ChartTitle(),
                      ],
                    );
            },
          ),
          AspectRatio(
            aspectRatio: 4,
            child: Padding(
              padding: const EdgeInsets.only(
                top: 0.0,
                right: 18.0,
              ),
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      spots: bitcoinPriceHistory?.asMap().entries.map((e) {
                            final index = e.key;
                            final item = e.value;
                            final value = item.$2;
                            return FlSpot(index.toDouble(), value);
                          }).toList() ??
                          [],
                      dotData: const FlDotData(show: false),
                      color: Colors.yellow,
                      barWidth: 1,
                      shadow: const Shadow(
                        color: Colors.yellow,
                        blurRadius: 2,
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            Colors.yellow.withValues(alpha: 0.2),
                            Colors.yellow.withValues(alpha: 0.0),
                          ],
                          stops: const [0.5, 1.0],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ],
                  lineTouchData: LineTouchData(
                    touchSpotThreshold: 5,
                    getTouchLineStart: (_, __) => -double.infinity,
                    getTouchLineEnd: (_, __) => double.infinity,
                    getTouchedSpotIndicator:
                        (LineChartBarData barData, List<int> spotIndexes) {
                      return spotIndexes.map((spotIndex) {
                        return TouchedSpotIndicatorData(
                          const FlLine(
                            color: Colors.red,
                            strokeWidth: 1.5,
                            dashArray: [8, 2],
                          ),
                          FlDotData(
                            show: true,
                            getDotPainter: (spot, percent, barData, index) {
                              return FlDotCirclePainter(
                                radius: 6,
                                color: Colors.yellow,
                                strokeWidth: 0,
                                strokeColor: Colors.yellow,
                              );
                            },
                          ),
                        );
                      }).toList();
                    },
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                        return touchedBarSpots.map((barSpot) {
                          final price = barSpot.y;
                          final date =
                              bitcoinPriceHistory![barSpot.x.toInt()].$1;
                          return LineTooltipItem(
                            '',
                            const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              TextSpan(
                                text: '${date.year}/${date.month}/${date.day}',
                                style: TextStyle(
                                  color: Colors.green.shade900,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              TextSpan(
                                text: '\n$price',
                                style: const TextStyle(
                                  color: Colors.yellow,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          );
                        }).toList();
                      },
                      // getTooltipColor: (LineBarSpot barSpot) => Colors.black,
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: const AxisTitles(
                      drawBelowEverything: true,
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: leftReservedSize,
                        // maxIncluded: false,
                        // minIncluded: false,
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 38,
                        // maxIncluded: false,
                        getTitlesWidget: (double value, TitleMeta meta) {
                          final date = bitcoinPriceHistory![value.toInt()].$1;
                          return SideTitleWidget(
                            // meta: meta,
                            axisSide: AxisSide.right,
                            child: Transform.rotate(
                              angle: -45 * 3.14 / 180,
                              child: Text(
                                '${date.month}/${date.day}',
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                duration: Duration.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartTitle extends StatelessWidget {
  const _ChartTitle();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 14),
        Text(
          'Api Monitoring',
          style: TextStyle(
            color: CustomColors.hitachiRed,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(
          '2023/12/19 - 2024/12/17',
          style: TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        SizedBox(height: 14),
      ],
    );
  }
}
