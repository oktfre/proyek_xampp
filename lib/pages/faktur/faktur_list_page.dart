import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/faktur_model.dart';
import 'faktur_form_page.dart';

import '../../services/faktur_pdf_service.dart';

/// ================= MODEL =================

/// ================= PAGE =================
class FakturListPage extends StatefulWidget {
  const FakturListPage({super.key});

  @override
  State<FakturListPage> createState() => _FakturListPageState();
}

class _FakturListPageState extends State<FakturListPage> {
  final List<FakturModel> _fakturs = [
    //FakturModel(
    //title: 'Faktur #FP001',
    //date: DateTime.now(),
    //),
  ];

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
                    hintText: 'Cari faktur...',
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
          child: _fakturs.isEmpty
              ? const Center(
                  child: Text('Belum ada faktur'),
                )
              : ListView.builder(
                  itemCount: _fakturs.length,
                  itemBuilder: (_, i) {
                    final item = _fakturs[i];
                    return _card(item);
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
            'Faktur Pembelian',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Tambah'),
            onPressed: () async {
              final result = await Navigator.push<FakturModel>(
                context,
                MaterialPageRoute(
                  builder: (_) => const FakturFormPage(
                      title: 'Tambah Faktur', type: 'faktur'),
                ),
              );

              if (result != null) {
                setState(() {
                  _fakturs.add(result);
                });
              }
            },
          ),
        ],
      ),
    );
  }

  /// ================= CARD =================
  Widget _card(FakturModel item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.receipt_long),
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
                  imagePath: 'path_gambar_faktur',
                ),
              );
            }
            if (v == 'edit') {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const FakturFormPage(
                      title: 'Edit Faktur', type: 'faktur'),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
