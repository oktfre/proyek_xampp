import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/doc_model.dart';
import 'faktur_form_page.dart';

import '../../services/faktur_pdf_service.dart';

/// ================= PAGE =================
class BarangDatangListPage extends StatefulWidget {
  const BarangDatangListPage({super.key});

  @override
  State<BarangDatangListPage> createState() => _BarangDatangListPageState();
}

class _BarangDatangListPageState extends State<BarangDatangListPage> {
  final List<DokumenModel> _items = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header(context),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Cari barang datang...',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.date_range),
                onPressed: () async {
                  await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime.now(),
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: _items.isEmpty
              ? const Center(
                  child: Text('Belum ada data barang datang'),
                )
              : ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (_, i) {
                    return _card(_items[i]);
                  },
                ),
        ),
      ],
    );
  }

  /// ================= HEADER =================
  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Text(
            'Barang Datang',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Tambah'),
            onPressed: () async {
              final result = await Navigator.push<DokumenModel>(
                context,
                MaterialPageRoute(
                  builder: (_) => const FakturFormPage(
                    title: 'Tambah Barang Datang',
                    type: 'tagihan',
                  ),
                ),
              );

              if (result != null && result.type == 'barang_datang') {
                setState(() {
                  _items.add(result);
                });
              }
            },
          ),
        ],
      ),
    );
  }

  /// ================= CARD =================
  Widget _card(DokumenModel item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.local_shipping),
        title: Text(item.title),
        subtitle: Text(
          DateFormat('dd MMM yyyy').format(item.date),
        ),
        trailing: PopupMenuButton(
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'print', child: Text('Cetak PDF')),
            PopupMenuItem(value: 'edit', child: Text('Edit')),
            PopupMenuItem(value: 'delete', child: Text('Hapus')),
          ],
          onSelected: (v) {
            if (v == 'print') {
              printDokumen(
                DokumenPrintModel(
                  title: item.title,
                  description: item.description,
                  date: item.date,
                  imagePath: 'path_gambar_barang_datang',
                ),
              );
            }
            if (v == 'edit') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FakturFormPage(
                      title: 'Edit Barang Datang', type: 'barang_datang'),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
