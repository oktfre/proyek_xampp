import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
//import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class DokumenPrintModel {
  final String title;
  final String description;
  final DateTime date;
  final String imagePath; // bisa URL atau lokal

  DokumenPrintModel({
    required this.title,
    required this.description,
    required this.date,
    required this.imagePath,
  });
}

Future<void> printDokumen(DokumenPrintModel data) async {
  final pdf = pw.Document();

  Uint8List? imageBytes;

  // ✅ kalau imagePath URL, download dulu
  if (data.imagePath.startsWith("http")) {
    final response = await http.get(Uri.parse(data.imagePath));
    if (response.statusCode == 200) {
      imageBytes = response.bodyBytes;
    }
  } else {
    // ✅ kalau lokal, baca file
    final file = File(data.imagePath);
    if (await file.exists()) {
      imageBytes = await file.readAsBytes();
    }
  }

  final imageProvider = imageBytes != null ? pw.MemoryImage(imageBytes) : null;

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              data.title.isEmpty ? "Tanpa Judul" : data.title,
              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 8),
            pw.Text("Deskripsi: ${data.description}"),
            pw.SizedBox(height: 8),
            pw.Text("Tanggal: ${data.date.toString()}"),
            pw.SizedBox(height: 16),
            if (imageProvider != null)
              pw.Center(
                child: pw.Image(imageProvider, width: 250),
              )
            else
              pw.Text("Gambar tidak tersedia"),
          ],
        );
      },
    ),
  );

  // ✅ langsung print / preview
  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async => pdf.save(),
  );
}
