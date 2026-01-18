import 'package:flutter/material.dart';
import '../../models/supplier_model.dart';
import '../../services/supplier_service.dart';

class SupplierFormPage extends StatefulWidget {
  final SupplierModel? supplier;
  const SupplierFormPage({super.key, this.supplier});

  @override
  State<SupplierFormPage> createState() => _SupplierFormPageState();
}

class _SupplierFormPageState extends State<SupplierFormPage> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _type = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.supplier != null) {
      _name.text = widget.supplier!.name;
      _phone.text = widget.supplier!.phone;
      _email.text = widget.supplier!.email;
      _type.text = widget.supplier!.type;
    }
  }

  void _error(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _save() async {
    if (_name.text.isEmpty || _phone.text.isEmpty) {
      _error('Nama dan kontak wajib diisi');
      return;
    }
    final model = SupplierModel(
      id: widget.supplier?.id,
      name: _name.text,
      phone: _phone.text,
      email: _email.text,
      type: _type.text,
      createdAt: DateTime.now(),
    );
    try {
      if (widget.supplier == null) {
        await SupplierService().addSupplier(model);
      } else {
        await SupplierService().updateSupplier(model);
      }
      Navigator.pop(context, model);
    } catch (e) {
      _error('Gagal menyimpan supplier');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.supplier == null ? 'Tambah Supplier' : 'Edit Supplier'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Nama')),
            TextField(
                controller: _phone,
                decoration: const InputDecoration(labelText: 'Kontak')),
            TextField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email')),
            TextField(
                controller: _type,
                decoration: const InputDecoration(labelText: 'Jenis Supplier')),
            const Spacer(),
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Simpan'),
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
