import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/faktur_model.dart';

class FakturDetailPage extends StatelessWidget {
  final FakturModel faktur;

  const FakturDetailPage({super.key, required this.faktur});

  @override
  Widget build(BuildContext context) {
    final imageUrl = "http://10.0.2.2/pos_api/uploads/faktur/${faktur.image}";

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Faktur')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ===== GAMBAR =====
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: faktur.image.isEmpty
                  ? Container(
                      height: 220,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Text("Tidak ada gambar"),
                      ),
                    )
                  : Image.network(
                      imageUrl,
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 220,
                        color: Colors.grey.shade300,
                        child: const Center(child: Text("Gambar gagal dimuat")),
                      ),
                    ),
            ),

            const SizedBox(height: 16),

            /// ===== JUDUL =====
            Text(
              faktur.title.isEmpty ? "Tanpa Judul" : faktur.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            /// ===== TANGGAL =====
            Text(
              DateFormat('dd MMM yyyy, HH:mm').format(faktur.createdAt),
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 16),

            Text(
              faktur.description.isEmpty
                  ? "Tidak ada keterangan"
                  : faktur.description,
              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
