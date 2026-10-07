import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:health_example/consts/enums.dart';

class SinFrequencyChart extends StatelessWidget {
  final StatsInterval interval;
  final List<int> sinFrequencies;

  const SinFrequencyChart({
    super.key,
    required this.interval,
    required this.sinFrequencies,
  });

  List<FlSpot> generateSpots() {
    List<FlSpot> spots = [];
    for (int i = 0; i < sinFrequencies.length; i++) {
      spots.add(FlSpot(i.toDouble() + 1, sinFrequencies[i].toDouble()));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    final spots = generateSpots();

    return SizedBox(
      height: 300,
      child: LineChart(
        LineChartData(
          minY: 0,
          maxY: 6,
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  return LineTooltipItem(
                    'Ziua ${spot.x.toInt()}\nFrecvență: ${spot.y.toInt()}',
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList();
              },
            ),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 1,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Theme.of(context).dividerColor.withAlpha(102),
                strokeWidth: 1,
              );
            },
          ),
          borderData: FlBorderData(
            show: true,
            border: Border(
              bottom: BorderSide(
                color: Theme.of(context).dividerColor,
                width: 1,
              ),
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: Theme.of(context).textTheme.bodySmall,
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: interval.days == 7 ? 1 : 5,
                reservedSize: 32,
                getTitlesWidget: (value, meta) {
                  // pentru 30 zile nu afișăm fiecare zi
                  if (interval.days == 30 && value % 5 != 0) {
                    return const SizedBox.shrink();
                  }
                  DateTime date = DateTime.now().subtract(
                      Duration(days: (interval.days - value.toInt())));
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '${date.day}/${date.month}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              barWidth: 3,
              color: Theme.of(context).colorScheme.primary,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: Theme.of(context).colorScheme.primary.withAlpha(50),
              ),
              spots: spots,
            ),
          ],
        ),
      ),
    );
  }
}
