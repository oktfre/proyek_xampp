import 'package:flutter/material.dart';

import '../../models/supplier_model.dart';
import '../../services/supplier_service.dart';
import 'supplier_form_page.dart';

class SupplierListPage extends StatefulWidget {
  const SupplierListPage({super.key});

  @override
  State<SupplierListPage> createState() => _SupplierListPageState();
}

class _SupplierListPageState extends State<SupplierListPage> {
  final _service = SupplierService();
  final ScrollController _scrollController = ScrollController();

  List<SupplierModel> _data = [];
  List<SupplierModel> _filtered = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // ================= LOAD DATA =================
  Future<void> _load() async {
    setState(() => _loading = true);

    try {
      final data = await _service.fetchSuppliers();

      setState(() {
        _data = data;
        _filtered = data;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      _snack('Gagal memuat data supplier', error: true);
    }
  }

  // ================= SEARCH =================
  void _search(String q) {
    if (q.isEmpty) {
      setState(() => _filtered = _data);
      return;
    }
    setState(() {
      _filtered = _data.where((s) {
        return s.name.toLowerCase().contains(q.toLowerCase()) ||
            s.type.toLowerCase().contains(q.toLowerCase());
      }).toList();
    });
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        // ===== SEARCH + ADD =====
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: _search,
                  decoration: const InputDecoration(
                    hintText: 'Cari supplier...',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Tambah'),
                onPressed: () async {
                  final res = await Navigator.push<SupplierModel>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SupplierFormPage(),
                    ),
                  );

                  if (res != null) {
                    await _service.addSupplier(res);
                    _load();
                  }
                },
              ),
            ],
          ),
        ),

        // ===== LIST =====
        Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('Data supplier kosong'))
                : Scrollbar(
                    controller: _scrollController,
                    thumbVisibility: true,
                    trackVisibility: true,
                    thickness: 6,
                    radius: const Radius.circular(10),
                    child: ListView.builder(
                      controller: _scrollController,
                      itemCount: _filtered.length,
                      itemBuilder: (_, i) {
                        final s = _filtered[i];
                        return ListTile(
                          leading: const Icon(Icons.store),
                          title: Text(s.name),
                          subtitle: Text('${s.type} • ${s.phone}'),
                          trailing: PopupMenuButton(
                            itemBuilder: (_) => const [
                              PopupMenuItem(value: 'edit', child: Text('Edit')),
                              PopupMenuItem(
                                  value: 'delete', child: Text('Hapus')),
                            ],
                            onSelected: (v) async {
                              if (v == 'edit') {
                                final res = await Navigator.push<SupplierModel>(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        SupplierFormPage(supplier: s),
                                  ),
                                );

                                if (res != null) {
                                  try {
                                    await _service.updateSupplier(res);
                                    _snack('Supplier berhasil diperbarui');
                                    _load(); // refresh otomatis
                                  } catch (e) {
                                    _snack('Gagal update supplier',
                                        error: true);
                                  }
                                }
                              }

                              if (v == 'delete') {
                                final ok = await _confirmDelete(context);
                                if (!ok) return;

                                try {
                                  await _service.deleteSupplier(s.id!);
                                  _snack('Supplier berhasil dihapus');
                                  _load(); // refresh otomatis
                                } catch (e) {
                                  _snack('Gagal menghapus supplier',
                                      error: true);
                                }
                              }
                            },
                          ),
                        );
                      },
                    ),
                  )),
      ],
    );
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final res = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Supplier'),
        content: const Text('Yakin ingin menghapus supplier ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    return res ?? false;
  }

  void _snack(String msg, {bool error = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: error ? Colors.red : Colors.green,
      ),
    );
  }
}
