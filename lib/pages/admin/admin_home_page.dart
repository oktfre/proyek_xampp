import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../services/report_service.dart';
import '../../widgets/stat_card.dart';

class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Ringkasan Keuangan",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          FutureBuilder<Map<String, dynamic>>(
            future: ReportService().fetchDashboardSummary(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (!snapshot.hasData) {
                return const Text('Data tidak tersedia');
              }

              final data = snapshot.data!;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: 200,
                    child: StatCard(
                      title: 'Penjualan',
                      value: data['sales'],
                    ),
                  ),
                  SizedBox(
                    width: 200,
                    child: StatCard(
                      title: 'Transaksi',
                      value: data['transactions'],
                    ),
                  ),
                  SizedBox(
                    width: 200,
                    child: StatCard(
                      title: 'Produk',
                      value: data['products'],
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

          /// ===== GRAFIK =====
          SizedBox(
            height: 300,
            child: BarChart(
              BarChartData(
                barGroups: [
                  BarChartGroupData(x: 0, barRods: [
                    BarChartRodData(toY: 50),
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(toY: 30),
                  ]),
                  BarChartGroupData(x: 2, barRods: [
                    BarChartRodData(toY: 20),
                  ]),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
