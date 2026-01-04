import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class DokumenPrintModel {
  final String title;
  final String description;
  final DateTime date;
  final String imagePath;

  DokumenPrintModel({
    required this.title,
    required this.description,
    required this.date,
    required this.imagePath,
  });
}

Future<void> printDokumen(DokumenPrintModel d) async {
  final pdf = pw.Document();

  final image = pw.MemoryImage(
    File(d.imagePath).readAsBytesSync(),
  );

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (_) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            d.title,
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Text(
            'Tanggal: ${d.date}',
            style: const pw.TextStyle(fontSize: 12),
          ),
          pw.SizedBox(height: 12),
          pw.Image(image, height: 300),
          pw.SizedBox(height: 12),
          pw.Text(d.description),
        ],
      ),
    ),
  );

  await Printing.layoutPdf(
    onLayout: (_) => pdf.save(),
  );
}
