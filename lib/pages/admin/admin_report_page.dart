import 'package:flutter/material.dart';

class AdminReportPage extends StatelessWidget {
  const AdminReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Laporan",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text("Laporan Mingguan"),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text("Laporan Bulanan"),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text("Laporan Tahunan"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
