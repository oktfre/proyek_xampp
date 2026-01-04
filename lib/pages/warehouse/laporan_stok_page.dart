import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LaporanStokPage extends StatefulWidget {
  const LaporanStokPage({super.key});

  @override
  State<LaporanStokPage> createState() => _LaporanStokPageState();
}

class _LaporanStokPageState extends State<LaporanStokPage> {
  List stockData = [];
  bool loading = true;

  Future getStock() async {
    var url = Uri.parse("http://localhost/pos_api/warehouse/stock.php");
    var res = await http.get(url);

    var body = jsonDecode(res.body);

    setState(() {
      stockData = body["data"];
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getStock();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Laporan Stok Barang",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text("ID")),
                          DataColumn(label: Text("Nama Barang")),
                          DataColumn(label: Text("Stok")),
                        ],
                        rows: stockData.map((item) {
                          int stok = int.parse(item["stock"].toString());

                          return DataRow(
                            color: MaterialStateColor.resolveWith(
                              (states) => stok <= 10
                                  ? Colors.red.shade200
                                  : Colors.white,
                            ),
                            cells: [
                              DataCell(Text(item["id"].toString())),
                              DataCell(Text(item["name"].toString())),
                              DataCell(Text(
                                item["stock"].toString(),
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: stok <= 10 ? Colors.red : Colors.black,
                                ),
                              )),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
