import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ReportChart extends StatelessWidget {
  final List<double> sales;
  final List<double> purchases;

  const ReportChart({
    super.key,
    required this.sales,
    required this.purchases,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: true),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: _spots(sales),
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,
            ),
            LineChartBarData(
              spots: _spots(purchases),
              isCurved: true,
              color: Colors.red,
              barWidth: 3,
            ),
          ],
        ),
      ),
    );
  }

  List<FlSpot> _spots(List<double> data) {
    return List.generate(
      data.length,
      (i) => FlSpot(i.toDouble(), data[i]),
    );
  }
}
