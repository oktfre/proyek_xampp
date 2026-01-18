import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/faktur_model.dart';
import 'faktur_form_page.dart' hide FakturService;

import '../../services/faktur_pdf_service.dart';
import '../../services/faktur_service.dart';

class FakturListPage extends StatefulWidget {
  const FakturListPage({super.key});

  @override
  State<FakturListPage> createState() => _FakturListPageState();
}

class _FakturListPageState extends State<FakturListPage> {
  final FakturService service = FakturService();

  List<FakturModel> fakturs = [];
  bool loading = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() => loading = true);

    fakturs = await service.getByType("faktur");

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header(context),
        const SizedBox(height: 8),
        Expanded(
          child: loading
              ? const Center(child: CircularProgressIndicator())
              : fakturs.isEmpty
                  ? const Center(child: Text('Belum ada faktur'))
                  : RefreshIndicator(
                      onRefresh: load,
                      child: ListView.builder(
                        itemCount: fakturs.length,
                        itemBuilder: (_, i) => _card(fakturs[i]),
                      ),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Faktur Pembelian',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Tambah'),
            onPressed: () async {
              final result = await Navigator.push<FakturModel>(
                context,
                MaterialPageRoute(
                  builder: (_) => const FakturFormPage(
                    title: 'Tambah Faktur',
                    type: 'faktur',
                  ),
                ),
              );

              if (result != null) {
                load();
              }
            },
          ),
        ],
      ),
    );
  }

  /// ================= CARD =================
  Widget _card(FakturModel item) {
    final imageUrl = "http://10.0.2.2/pos_api/uploads/faktur/${item.image}";

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: item.image.isEmpty
              ? const Icon(Icons.image_not_supported, size: 40)
              : Image.network(
                  imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.broken_image, size: 40),
                ),
        ),
        title: Text(
          item.title.isEmpty ? "Tanpa Judul" : item.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          DateFormat('dd MMM yyyy').format(item.createdAt),
        ),
        trailing: _menu(item),
      ),
    );
  }

  Widget _menu(FakturModel item) {
    return PopupMenuButton(
      itemBuilder: (_) => const [
        PopupMenuItem(value: 'print', child: Text('Cetak PDF')),
        //PopupMenuItem(value: 'edit', child: Text('Edit')),
        PopupMenuItem(value: 'delete', child: Text('Hapus')),
      ],
      onSelected: (v) async {
        if (v == 'print') {
          final urlImage =
              "http://10.0.2.2/pos_api/uploads/faktur/${item.image}";

          try {
            await printDokumen(
              DokumenPrintModel(
                title: item.title,
                description: item.description,
                date: item.createdAt,
                imagePath: urlImage,
              ),
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Gagal cetak PDF: $e")),
            );
          }
        }

        if (v == 'edit') {
          final result = await Navigator.push<FakturModel>(
            context,
            MaterialPageRoute(
              builder: (_) => FakturFormPage(
                title: 'Edit Faktur',
                type: 'faktur',
                data: item,
              ),
            ),
          );

          if (result != null) {
            load();

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Berhasil diupdate'),
                backgroundColor: Colors.green,
              ),
            );
          }
        }

        if (v == 'delete') {
          final confirm = await showDialog<bool>(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text('Konfirmasi'),
              content: const Text('Yakin ingin menghapus data ini?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: const Text('Hapus'),
                ),
              ],
            ),
          );

          if (confirm == true) {
            await service.delete(item.id);
            load();

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Berhasil dihapus'),
                backgroundColor: Colors.green,
              ),
            );
          }
        }
      },
    );
  }
}
