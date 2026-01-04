import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'dart:io';
import 'package:path/path.dart' as path;

enum DocumentType { faktur, barang_datang, tagihan }

class DocumentCreatePage extends StatefulWidget {
  const DocumentCreatePage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _DocumentCreatePageState createState() => _DocumentCreatePageState();
}

class _DocumentCreatePageState extends State<DocumentCreatePage> {
  DocumentType _type = DocumentType.faktur;
  final TextEditingController numberCtrl = TextEditingController();
  final TextEditingController supplierCtrl = TextEditingController();
  final TextEditingController descCtrl = TextEditingController();
  final TextEditingController totalCtrl = TextEditingController();
  File? _image;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Document')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<DocumentType>(
              value: _type,
              items: DocumentType.values.map((e) {
                return DropdownMenuItem(
                  value: e,
                  child: Text(e.name.toUpperCase()),
                );
              }).toList(),
              onChanged: (v) => setState(() => _type = v!),
            ),
            TextField(
                controller: numberCtrl,
                decoration: const InputDecoration(labelText: 'Number')),
            TextField(
                controller: supplierCtrl,
                decoration: const InputDecoration(labelText: 'Supplier')),
            TextField(
                controller: descCtrl,
                decoration: const InputDecoration(labelText: 'Description')),
            TextField(
                controller: totalCtrl,
                decoration: const InputDecoration(labelText: 'Total')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (_image == null) {
      // handle no image selected as needed
    }

    final data = FormData.fromMap({
      'type': _type.name,
      'document_number': numberCtrl.text,
      'supplier_name': supplierCtrl.text,
      'description': descCtrl.text,
      'total': totalCtrl.text,
      if (_image != null)
        'image': await MultipartFile.fromFile(
          _image!.path,
          filename: path.basename(_image!.path),
        ),
    });

    final dio = Dio();
    await dio.post(
      'http://10.0.2.2/pos_api/documents/create.php',
      data: data,
    );
  }

  @override
  void dispose() {
    numberCtrl.dispose();
    supplierCtrl.dispose();
    descCtrl.dispose();
    totalCtrl.dispose();
    super.dispose();
  }
}
