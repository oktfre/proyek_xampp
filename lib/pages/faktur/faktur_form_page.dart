import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toko_multi_role/models/doc_model.dart';

import '../../models/faktur_model.dart';

class FakturFormPage extends StatefulWidget {
  final String title;
  final String type; // faktur | tagihan | barang_datang

  const FakturFormPage({super.key, required this.title, required this.type});

  @override
  State<FakturFormPage> createState() => _FakturFormPageState();
}

class FakturService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://10.0.2.2/pos_api'));

  Future<void> upload(FakturModel f, String type) async {
    final form = FormData.fromMap({
      'title': f.title,
      'description': f.description,
      'type': type,
      'image': await MultipartFile.fromFile(f.imagePath),
    });

    await _dio.post('/faktur/upload.php', data: form);
  }
}

class _FakturFormPageState extends State<FakturFormPage> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  File? _image;

  // ================= PICK IMAGE =================
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (file == null) return;

    final ext = file.path.split('.').last.toLowerCase();
    final size = await file.length();

    if (!['jpg', 'jpeg', 'png'].contains(ext)) {
      _error('Format harus JPG / JPEG / PNG');
      return;
    }

    if (size > 2 * 1024 * 1024) {
      _error('Ukuran gambar maksimal 2MB');
      return;
    }

    setState(() => _image = File(file.path));
  }

  // ================= SAVE =================
  void _save() async {
    if (_titleController.text.isEmpty) {
      _error('Judul wajib diisi');
      return;
    }

    if (_image == null) {
      _error('Gambar wajib diupload');
      return;
    }

    final faktur = FakturModel(
      title: _titleController.text,
      description: _descController.text,
      date: DateTime.now(),
      imagePath: _image!.path,
    );

    await FakturService().upload(faktur, widget.type);

    Navigator.pop(
      context,
      DokumenModel(
        title: faktur.title,
        description: faktur.description,
        date: faktur.date,
        imagePath: faktur.imagePath,
        type: widget.type,
      ),
    );
  }

  void _error(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== IMAGE =====
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _image == null
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.upload_file, size: 40),
                            Text('Upload Faktur (JPG / PNG, max 2MB)')
                          ],
                        ),
                      )
                    : Image.file(_image!, fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 16),

            // ===== JUDUL =====
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Faktur',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            // ===== KETERANGAN =====
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Keterangan',
                border: OutlineInputBorder(),
              ),
            ),

            const Spacer(),

            // ===== SIMPAN =====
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
