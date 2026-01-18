import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/faktur_model.dart';

class FakturFormPage extends StatefulWidget {
  final String title;
  final String type;
  final FakturModel? data;

  const FakturFormPage({
    super.key,
    required this.title,
    required this.type,
    this.data,
  });

  @override
  State<FakturFormPage> createState() => _FakturFormPageState();
}

class FakturService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2/pos_api',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {"Accept": "application/json"},
    ),
  );

  Future<String> upload({
    required String title,
    required String description,
    required String type,
    required File image,
  }) async {
    final form = FormData.fromMap({
      "title": title,
      "description": description,
      "type": type,
      "image": await MultipartFile.fromFile(
        image.path,
        filename: image.path.split('/').last,
      ),
    });

    final res = await _dio.post('/faktur/upload.php', data: form);

    return res.data["data"]["image"];
  }
}

class _FakturFormPageState extends State<FakturFormPage> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  File? _image;
  String? serverImageUrl;

  @override
  void initState() {
    super.initState();

    if (widget.data != null) {
      _titleController.text = widget.data!.title;
      _descController.text = widget.data!.description;

      if (widget.data!.image.isNotEmpty) {
        serverImageUrl =
            "http://10.0.2.2/pos_api/uploads/faktur/${widget.data!.image}";
      }
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );

    if (file == null) return;

    final ext = file.path.split('.').last.toLowerCase();
    final size = await file.length();

    if (!['jpg', 'jpeg', 'png', 'webp'].contains(ext)) {
      _error('Format harus JPG / JPEG / PNG / WEBP');
      return;
    }

    if (size > 5 * 1024 * 1024) {
      _error('Ukuran gambar maksimal 5MB');
      return;
    }

    setState(() => _image = File(file.path));
  }

  bool saving = false;
  Future<void> _save() async {
    if (_titleController.text.isEmpty) {
      _error('Judul wajib diisi');
      return;
    }

    if (_image == null) {
      _error('Gambar wajib diupload');
      return;
    }

    try {
      final filename = await FakturService().upload(
        title: _titleController.text,
        description: _descController.text,
        type: widget.type,
        image: _image!,
      );

      Navigator.pop(
        context,
        FakturModel(
          id: 0,
          title: _titleController.text,
          description: _descController.text,
          image: filename,
          type: widget.type,
          createdAt: DateTime.now(),
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Faktur berhasil disimpan'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      _error('Gagal menyimpan faktur');
    }
  }

  /// ================= ERROR =================
  void _error(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  /// ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// ===== IMAGE =====
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: _image != null
                    ? Image.file(_image!, fit: BoxFit.cover)
                    : (serverImageUrl != null
                        ? Image.network(
                            serverImageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Center(
                              child: Text("Gagal memuat gambar"),
                            ),
                          )
                        : const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.upload_file, size: 40),
                                SizedBox(height: 6),
                                Text(
                                    'Upload Faktur (JPG / PNG / WEBP, max 5MB)')
                              ],
                            ),
                          )),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Keterangan',
                border: OutlineInputBorder(),
              ),
            ),

            const Spacer(),

            ElevatedButton.icon(
              icon: saving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: Text(saving ? 'Menyimpan...' : 'Simpan'),
              onPressed: saving ? null : _save,
            )
          ],
        ),
      ),
    );
  }
}
