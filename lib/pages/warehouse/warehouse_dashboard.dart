import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:toko_multi_role/pages/warehouse/laporan_barang_keluar.dart';
import 'package:toko_multi_role/pages/warehouse/laporan_barang_masuk.dart';
import 'package:toko_multi_role/pages/warehouse/penerimaan_barang.dart';
import 'package:toko_multi_role/pages/warehouse/pengeluaran_barang.dart';

import '../../services/auth_service.dart';
import '../../widgets/account_sheet.dart';
import '../login_page.dart';
import 'kelola_barang.dart';
import 'laporan_stok.dart';

class WarehouseDashboard extends StatefulWidget {
  const WarehouseDashboard({super.key});

  @override
  State<WarehouseDashboard> createState() => _WarehouseDashboardState();
}

class _WarehouseDashboardState extends State<WarehouseDashboard> {
  final bool collapsed = false;

  bool loading = true;
  List stock = [];

  int totalBarang = 0;
  int barangMasuk = 0;
  int barangKeluar = 0;
  //int totalUser = 0;

  loadData() async {
    var res = await http.get(
      Uri.parse("http://10.0.2.2/pos_api/warehouse/dashboard.php"),
    );

    var data = jsonDecode(res.body);

    setState(() {
      totalBarang = data['total_barang'];
      barangMasuk = data['barang_masuk'];
      barangKeluar = data['barang_keluar'];
      //totalUser = data['user'];
      stock = data['low_stock'];
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Widget infoCard(icon, title, value, color) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black12, blurRadius: 5, offset: Offset(0, 3))
          ]),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500)),
              Text("$value",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold))
            ],
          )
        ],
      ),
    );
  }

  void onProfileTap(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (_) => const AccountSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().user;
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.deepPurple,
              ),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () => onProfileTap(context),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: collapsed
                            ? CircleAvatar(
                                radius: 16,
                                child: Text(user?['name'][0].toUpperCase()),
                              )
                            : Row(
                                children: [
                                  CircleAvatar(
                                    radius: 16,
                                    child: Text(user?['name'][0].toUpperCase()),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          user?['name'],
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Text(
                                          user?['role'],
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ]),
            ),
            ListTile(
              leading: Icon(Icons.dashboard),
              title: Text("Dashboard"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WarehouseDashboard()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.list_alt),
              title: const Text("Kelola Barang"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const KelolaBarangPage()),
                );
              },
            ),
            ExpansionTile(
              leading: Icon(Icons.swap_vert),
              title: Text("Transaksi"),
              children: [
                ListTile(
                  title: Text("Barang Masuk"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const PenerimaanBarangPage()),
                    );
                  },
                ),
                ListTile(
                  title: Text("Barang Keluar"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const PengeluaranBarangPage()),
                    );
                  },
                ),
              ],
            ),
            ExpansionTile(
              leading: Icon(Icons.description),
              title: Text("Laporan"),
              children: [
                ListTile(
                  title: Text("Laporan Stok"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LaporanStokPage()),
                    );
                  },
                ),
                ListTile(
                  title: Text("Laporan Barang Masuk"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LaporanBarangMasukPage()),
                    );
                  },
                ),
                ListTile(
                  title: Text("Laporan Barang Keluar"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LaporanBarangKeluarPage()),
                    );
                  },
                ),
              ],
            ),
            const Spacer(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text(
                'Keluar',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Keluar'),
                    content: const Text('Yakin ingin logout?'),
                    actions: [
                      TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: const Text('Batal')),
                      ElevatedButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: const Text('Keluar')),
                    ],
                  ),
                );
                if (ok == true) {
                  context.read<AuthService>().logout();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (_) => false,
                  );
                }
              },
            ),
            const SizedBox(height: 10),
          ],
          /*Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text("Versi 1.0.0",
                  style: TextStyle(color: Colors.grey, fontSize: 12)),
            ),*/
        ),
      ),
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.deepPurple,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    childAspectRatio: 2,
                    children: [
                      infoCard(Icons.inventory, "Data Barang", totalBarang,
                          Colors.purple),
                      infoCard(Icons.move_down, "Barang Masuk", barangMasuk,
                          Colors.green),
                      infoCard(Icons.outbox, "Barang Keluar", barangKeluar,
                          Colors.orange),
                      //infoCard(Icons.people, "User", totalUser, Colors.blue),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                              color: Colors.black12,
                              blurRadius: 5,
                              offset: Offset(0, 3))
                        ]),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Stok barang telah mencapai batas minimum",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 10),
                        SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: DataTable(
                              columns: const [
                                DataColumn(label: Text("ID")),
                                DataColumn(label: Text("Nama Barang")),
                                //DataColumn(label: Text("Jenis")),
                                DataColumn(label: Text("Stok")),
                              ],
                              rows: stock.map((item) {
                                return DataRow(
                                  color: MaterialStateProperty.resolveWith(
                                      (states) => Colors.red.shade100),
                                  cells: [
                                    DataCell(Text(item["id"].toString())),
                                    DataCell(Text(item["name"])),
                                    //DataCell(Text(item["category"] ?? "-")),
                                    DataCell(Text(item["stock"].toString())),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
