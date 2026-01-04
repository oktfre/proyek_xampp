import 'package:flutter/material.dart';

class PengeluaranBarangPage extends StatefulWidget {
  const PengeluaranBarangPage({super.key});

  @override
  State<PengeluaranBarangPage> createState() =>
      _PengeluaranBarangPageState();
}

class _PengeluaranBarangPageState extends State<PengeluaranBarangPage> {
  final productController = TextEditingController();
  final qtyController = TextEditingController();
  final destinationController = TextEditingController();
  final noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Pengeluaran Barang",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),

          TextField(
            controller: productController,
            decoration: const InputDecoration(
                labelText: "Product ID", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),

          TextField(
            controller: destinationController,
            decoration: const InputDecoration(
                labelText: "Tujuan", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),

          TextField(
            controller: qtyController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
                labelText: "Qty", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 10),

          TextField(
            controller: noteController,
            decoration: const InputDecoration(
                labelText: "Catatan", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 20),

          ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Pengeluaran barang disimpan")));
              },
              child: const Text("KIRIM"))
        ],
      ),
    );
  }
}
