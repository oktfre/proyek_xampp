import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LaporanStokPage extends StatefulWidget {
  const LaporanStokPage({super.key});

  @override
  State<LaporanStokPage> createState() => _LaporanStokPageState();
}

class _LaporanStokPageState extends State<LaporanStokPage> {
  List items = [];
  bool loading = true;

  Future loadData() async {
    var url = Uri.parse("http://10.0.2.2/pos_api/warehouse/stock.php");
    var res = await http.get(url);

    var body = jsonDecode(res.body);
    setState(() {
      items = body["data"];
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Laporan Stok"),
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text("ID")),
                    DataColumn(label: Text("Nama")),
                    DataColumn(label: Text("Stok")),
                  ],
                  rows: items.map((item) {
                    int stok = int.parse(item["stock"].toString());
                    return DataRow(
                      color: MaterialStateColor.resolveWith(
                        (states) =>
                            stok <= 10 ? Colors.red.shade200 : Colors.white,
                      ),
                      cells: [
                        DataCell(Text(item["id"].toString())),
                        DataCell(Text(item["name"].toString())),
                        DataCell(Text(
                          item["stock"].toString(),
                          style: TextStyle(
                            color: stok <= 10 ? Colors.red : Colors.black,
                            fontWeight: stok <= 10
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        )),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
    );
  }
}
