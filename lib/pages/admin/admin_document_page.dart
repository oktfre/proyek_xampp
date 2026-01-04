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
          // ===== TAB BAR =====
          TabBar(
            tabs: [
              Tab(text: 'Faktur'),
              Tab(text: 'Barang Datang'),
              Tab(text: 'Tagihan'),
            ],
          ),

          // ===== ISI TAB =====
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
