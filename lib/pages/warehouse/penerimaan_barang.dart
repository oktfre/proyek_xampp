import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PenerimaanBarangPage extends StatefulWidget {
  const PenerimaanBarangPage({super.key});

  @override
  State<PenerimaanBarangPage> createState() => _PenerimaanBarangPageState();
}

class _PenerimaanBarangPageState extends State<PenerimaanBarangPage> {
  //final productController = TextEditingController();
  final productnamaController = TextEditingController();
  final qtyController = TextEditingController();
  final supplierController = TextEditingController();
  final supplierNameController = TextEditingController();
  final noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: const Text("Kelola Barang"),
          backgroundColor: Colors.deepPurple,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Penerimaan Barang",
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                /*TextField(
                  controller: productController,
                  decoration: const InputDecoration(
                      labelText: "Product ID", border: OutlineInputBorder()),
                ),*/
                TextField(
                  controller: productnamaController,
                  decoration: const InputDecoration(
                    labelText: "Nama Product",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                /*TextField(
                  controller: supplierController,
                  decoration: const InputDecoration(
                      labelText: "Supplier ID", border: OutlineInputBorder()),
                ),
                const SizedBox(height: 10),*/
                TextField(
                  controller: supplierNameController,
                  decoration: const InputDecoration(
                    labelText: "Nama Supplier",
                    border: OutlineInputBorder(),
                  ),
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
                      simpanBarangMasuk();
                      /*ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text("Penerimaan barang disimpan")));*/
                    },
                    child: const Text("SIMPAN"))
              ],
            ),
          ),
        ));
  }

  Future simpanBarangMasuk() async {
    final url = Uri.parse("http://10.0.2.2/pos_api/warehouse/in_add.php");

    final response = await http.post(url, body: {
      //"product_id": productController.text,
      "product_name": productnamaController.text,
      //"supplier_id": supplierController.text,
      "supplier_name": supplierNameController.text,
      "qty": qtyController.text,
      "note": noteController.text,
    });

    print(response.body);

    final data = jsonDecode(response.body);

    if (data["status"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data["message"])),
      );
      //productController.clear();
      productnamaController.clear();
      supplierController.clear();
      qtyController.clear();
      noteController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data["message"])),
      );
    }
  }
}
