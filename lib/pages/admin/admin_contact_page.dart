import 'package:flutter/material.dart';
import '../supplier/supplier_list_page.dart';

class AdminContactPage extends StatelessWidget {
  const AdminContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SupplierListPage();
    /* return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Kontak Supplier",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          const Text("Nama, Kontak, Jenis Supplier, Email"),
        ],
      ),
    );*/
  }
}
