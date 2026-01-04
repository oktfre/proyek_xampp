import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'penerimaan_barang.dart';
import 'pengeluaran_barang.dart';
import 'laporan_stok.dart';
import 'warehouse_home.dart';

class WarehouseDashboard extends StatefulWidget {
  const WarehouseDashboard({super.key});

  @override
  State<WarehouseDashboard> createState() => _WarehouseDashboardState();
}

class _WarehouseDashboardState extends State<WarehouseDashboard> {
  int selectedPage = 0;

  final pages = const [
    WarehouseHomePage(),
    PenerimaanBarangPage(),
    PengeluaranBarangPage(),
    LaporanStokPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Warehouse Panel")),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text("Menu Gudang", style: TextStyle(fontSize: 20)),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                setState(() => selectedPage = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.move_to_inbox),
              title: const Text("Penerimaan Barang"),
              onTap: () {
                setState(() => selectedPage = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.outbox),
              title: const Text("Pengeluaran Barang"),
              onTap: () {
                setState(() => selectedPage = 1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.inventory),
              title: const Text("Laporan Stok"),
              onTap: () {
                setState(() => selectedPage = 2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: pages[selectedPage],
    );
  }

  Future cekStokRendah() async {
    final res = await http
        .get(Uri.parse("http://localhost/pos_api/warehouse/low_stock.php"));

    final data = jsonDecode(res.body);
    if (data['count'] > 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Ada ${data['count']} barang stok hampir habis!")));
    }
  }
}
