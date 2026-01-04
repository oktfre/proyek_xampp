import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../models/faktur_model.dart';

class FakturDetailPage extends StatelessWidget {
  final FakturModel faktur;

  const FakturDetailPage({super.key, required this.faktur});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Faktur')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== GAMBAR =====
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(faktur.imagePath),
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // ===== JUDUL =====
            Text(
              faktur.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // ===== TANGGAL =====
            Text(
              DateFormat('dd MMM yyyy, HH:mm').format(faktur.date),
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 16),

            // ===== KETERANGAN =====
            Text(
              faktur.description,
              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
