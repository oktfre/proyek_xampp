import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class KelolaBarangPage extends StatefulWidget {
  const KelolaBarangPage({super.key});

  @override
  State<KelolaBarangPage> createState() => _KelolaBarangPageState();
}

class _KelolaBarangPageState extends State<KelolaBarangPage> {
  final ScrollController vertical = ScrollController();
  final ScrollController horizontal = ScrollController();

  List products = [];
  bool loading = true;

  Future loadProducts() async {
    var res = await http.get(
      Uri.parse("http://10.0.2.2/pos_api/warehouse/products.php"),
    );
    var data = jsonDecode(res.body);

    setState(() {
      products = data["data"];
      loading = false;
    });
  }

  @override
  void dispose() {
    vertical.dispose();
    horizontal.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  Future deleteProduct(id) async {
    await http.post(
      Uri.parse("http://10.0.2.2/pos_api/warehouse/products.php"),
      body: {"id": id.toString()},
    );
    loadProducts();
  }

  Future openForm({Map? product}) async {
    //TextEditingController idBar =
    //TextEditingController(text: product?['id']?.toString() ?? "");
    TextEditingController name =
        TextEditingController(text: product?['name'] ?? "");
    TextEditingController stock =
        TextEditingController(text: product?['stock']?.toString() ?? "");
    TextEditingController price =
        TextEditingController(text: product?['price']?.toString() ?? "");

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Text(product == null ? "Tambah Barang" : "Edit Barang"),
        content: SizedBox(
          width: 350,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /*TextFormField(
                  controller: idBar,
                  decoration: const InputDecoration(
                    labelText: "ID Barang",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => v!.isEmpty ? "ID barang wajib diisi" : null,
                ),
                const SizedBox(height: 10),*/
                TextFormField(
                  controller: name,
                  decoration: const InputDecoration(
                    labelText: "Nama Barang",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      v!.isEmpty ? "Nama barang wajib diisi" : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Stok",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v!.isEmpty) return "Stok wajib diisi";
                    if (int.tryParse(v) == null) return "Stok harus angka";
                    if (int.parse(v) < 0) return "Stok tidak boleh minus";
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: price,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Price",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    if (v!.isEmpty) return "Price wajib diisi";
                    if (int.tryParse(v) == null) return "Price harus angka";
                    if (int.parse(v) < 0) return "Price tidak boleh minus";
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Batal")),
          ElevatedButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;

              await http.post(
                Uri.parse("http://10.0.2.2/pos_api/warehouse/products.php"),
                body: product == null
                    ? {
                        "name": name.text,
                        "stock": stock.text,
                        "price": price.text,
                      }
                    : {
                        "id": product["id"].toString(),
                        "name": name.text,
                        "stock": stock.text,
                        "price": price.text,
                      },
              );

              Navigator.pop(context);
              loadProducts();
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  Widget modernCard(Widget child) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Kelola Barang"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => openForm(),
          )
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(14),
              child: modernCard(
                Column(
                  children: [
                    Expanded(
                      child: Scrollbar(
                        controller: vertical,
                        thumbVisibility: true,
                        trackVisibility: true,
                        child: SingleChildScrollView(
                          controller: vertical,
                          scrollDirection: Axis.vertical,
                          child: Scrollbar(
                            controller: horizontal,
                            thumbVisibility: true,
                            trackVisibility: true,
                            notificationPredicate: (notif) =>
                                notif.metrics.axis == Axis.horizontal,
                            child: SingleChildScrollView(
                              controller: horizontal,
                              scrollDirection: Axis.horizontal,
                              child: DataTable(
                                headingRowColor: MaterialStateProperty.all(
                                    Colors.deepPurple.shade50),
                                columns: const [
                                  DataColumn(label: Text("ID Barang")),
                                  DataColumn(label: Text("Nama Barang")),
                                  DataColumn(label: Text("Stok")),
                                  DataColumn(label: Text("Price")),
                                  DataColumn(label: Text("Aksi")),
                                ],
                                rows: products.map((item) {
                                  return DataRow(
                                    color: MaterialStateProperty.resolveWith(
                                      (states) =>
                                          int.parse(item["stock"].toString()) <=
                                                  10
                                              ? Colors.red.shade100
                                              : Colors.white,
                                    ),
                                    cells: [
                                      DataCell(Text(item["id"].toString())),
                                      DataCell(Text(item["name"])),
                                      DataCell(Text(item["stock"].toString())),
                                      DataCell(Text(item["price"].toString())),
                                      DataCell(Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.edit,
                                                color: Colors.blue),
                                            onPressed: () =>
                                                openForm(product: item),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete,
                                                color: Colors.red),
                                            onPressed: () =>
                                                deleteProduct(item["id"]),
                                          ),
                                        ],
                                      )),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Scrollbar(
                      controller: horizontal,
                      thumbVisibility: true,
                      trackVisibility: true,
                      child: SingleChildScrollView(
                        controller: horizontal,
                        scrollDirection: Axis.horizontal,
                        child: const SizedBox(width: 1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
