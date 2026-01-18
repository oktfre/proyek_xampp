import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class LaporanBarangKeluarPage extends StatefulWidget {
  const LaporanBarangKeluarPage({super.key});

  @override
  State<LaporanBarangKeluarPage> createState() =>
      _LaporanBarangKeluarPageState();
}

class _LaporanBarangKeluarPageState extends State<LaporanBarangKeluarPage> {
  List laporan = [];
  bool loading = true;

  loadData() async {
    var res = await http.get(
      Uri.parse("http://10.0.2.2/pos_api/warehouse/laporan_keluar.php"),
    );
    var data = jsonDecode(res.body);

    setState(() {
      laporan = data["data"];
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
        title: Text("Laporan Barang Keluar"),
        backgroundColor: Colors.deepPurple,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: laporan.length,
              itemBuilder: (context, i) {
                var item = laporan[i];
                return Card(
                  child: ListTile(
                    title: Text("${item['product_name']}  (-${item['qty']})"),
                    subtitle: Text(
                        "Tujuan : ${item['destination']}\nCatatan : ${item['note']}\nTanggal : ${item['created_at']}"),
                  ),
                );
              },
            ),
    );
  }
}
