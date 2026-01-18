import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PengeluaranBarangPage extends StatefulWidget {
  const PengeluaranBarangPage({super.key});

  @override
  State<PengeluaranBarangPage> createState() => _PengeluaranBarangPageState();
}

class _PengeluaranBarangPageState extends State<PengeluaranBarangPage> {
  //final productController = TextEditingController();
  final productNameController = TextEditingController();
  final qtyController = TextEditingController();
  final destinationController = TextEditingController();
  final noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengeluaran Barang"),
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Form Pengeluaran Barang",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              //TextField(
              //controller: productController,
              //decoration: const InputDecoration(
              //labelText: "Product ID", border: OutlineInputBorder()),
              //),

              TextField(
                controller: productNameController,
                decoration: const InputDecoration(
                  labelText: "Nama Produk",
                  border: OutlineInputBorder(),
                ),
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
                onPressed: kirimBarangKeluar,
                child: const Text("KIRIM"),
              )
            ],
          ),
        ),
      ),
    );
  }

  Future kirimBarangKeluar() async {
    final url = Uri.parse("http://10.0.2.2/pos_api/warehouse/out_add.php");

    final res = await http.post(url, body: {
      "product_name": productNameController.text,
      "qty": qtyController.text,
      "destination": destinationController.text,
      "note": noteController.text,
    });

    final data = jsonDecode(res.body);

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(data["message"])));

    if (data["status"] == true) {
      //productController.clear();
      productNameController.clear();
      qtyController.clear();
      destinationController.clear();
      noteController.clear();
    }
  }
}
