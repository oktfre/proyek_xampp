import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> printReportPdf({
  required String title,
  required String period,
  required int sales,
  required int purchases,
}) async {
  final pdf = pw.Document();

  final profit = sales - purchases;

  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) {
        return pw.Padding(
          padding: const pw.EdgeInsets.all(24),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  title,
                  style: pw.TextStyle(
                    fontSize: 22,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 8),
              pw.Center(child: pw.Text(period)),
              pw.Divider(),
              pw.SizedBox(height: 16),
              _row('Penjualan', sales),
              _row('Pembelian', purchases),
              pw.Divider(),
              _row('Untung', profit),
              pw.Spacer(),
              pw.Text(
                'Dicetak: ${DateTime.now()}',
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          ),
        );
      },
    ),
  );

  await Printing.layoutPdf(
    onLayout: (format) async => pdf.save(),
  );
}

pw.Widget _row(String title, int value) {
  return pw.Padding(
    padding: const pw.EdgeInsets.symmetric(vertical: 6),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(title),
        pw.Text('Rp ${value.toString()}'),
      ],
    ),
  );
}



/*import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> generateReportPdf(
  String title,
  int sales,
  int purchases,
) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (_) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(title,
              style: pw.TextStyle(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
              )),
          pw.SizedBox(height: 16),
          pw.Text('Total Penjualan : Rp $sales'),
          pw.Text('Total Pembelian : Rp $purchases'),
          pw.Text('Untung / Rugi : Rp ${sales - purchases}'),
          pw.SizedBox(height: 24),
          pw.Text('Dicetak otomatis oleh sistem'),
        ],
      ),
    ),
  );

  await Printing.layoutPdf(
    onLayout: (_) => pdf.save(),
  );
}
*/