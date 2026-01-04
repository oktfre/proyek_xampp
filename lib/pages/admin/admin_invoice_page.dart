import 'package:flutter/material.dart';

import '../faktur/faktur_list_page.dart';
import '../faktur/barang_datang_list_page.dart';
import '../faktur/tagihan_list_page.dart';

class AdminInvoicePage extends StatelessWidget {
  const AdminInvoicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: const [
          TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorWeight: 3,
            tabs: [
              Tab(icon: Icon(Icons.receipt_long), text: 'Faktur'),
              Tab(icon: Icon(Icons.local_shipping), text: 'Barang Datang'),
              Tab(icon: Icon(Icons.request_quote), text: 'Tagihan'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                FakturListPage(),
                BarangDatangListPage(),
                TagihanListPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
