import 'package:flutter/material.dart';

class PenerimaanBarangPage extends StatefulWidget {
  const PenerimaanBarangPage({super.key});

  @override
  State<PenerimaanBarangPage> createState() => _PenerimaanBarangPageState();
}

class _PenerimaanBarangPageState extends State<PenerimaanBarangPage> {
  final productController = TextEditingController();
  final qtyController = TextEditingController();
  final supplierController = TextEditingController();
  final noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Penerimaan Barang",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            TextField(
              controller: productController,
              decoration: const InputDecoration(
                  labelText: "Product ID", border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: supplierController,
              decoration: const InputDecoration(
                  labelText: "Supplier ID", border: OutlineInputBorder()),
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
                  // nanti koneksi ke API
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text("Penerimaan barang disimpan")));
                },
                child: const Text("SIMPAN"))
          ],
        ),
      ),
    );
  }
}
