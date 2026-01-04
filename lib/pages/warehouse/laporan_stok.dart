import 'package:flutter/material.dart';

class LaporanStokPage extends StatelessWidget {
  const LaporanStokPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Laporan Stok",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),

          Text("Nanti diisi dengan data dari API products + stock"),
        ],
      ),
    );
  }
}
