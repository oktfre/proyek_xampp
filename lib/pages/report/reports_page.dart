import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../services/report_pdf.dart';
import '../../services/report_service.dart';

import '../../widgets/report_charts.dart';

enum ReportType { weekly, monthly, yearly }

class ReportBasePage extends StatefulWidget {
  final String title;
  final ReportType type;

  const ReportBasePage({
    super.key,
    required this.title,
    required this.type,
  });

  @override
  State<ReportBasePage> createState() => _ReportBasePageState();
}

DateTimeRange getRangeByType(String type) {
  final now = DateTime.now();

  switch (type) {
    case 'weekly':
      return DateTimeRange(
        start: now.subtract(const Duration(days: 7)),
        end: now,
      );
    case 'monthly':
      return DateTimeRange(
        start: DateTime(now.year, now.month, 1),
        end: now,
      );
    case 'yearly':
      return DateTimeRange(
        start: DateTime(now.year, 1, 1),
        end: now,
      );
    default:
      return DateTimeRange(
        start: now.subtract(const Duration(days: 7)),
        end: now,
      );
  }
}

class _ReportBasePageState extends State<ReportBasePage> {
  final _service = ReportService();

  bool _loading = true;
  DateTimeRange? _range;

  List<double> sales = [];
  List<double> purchases = [];
  int totalSales = 0;
  int totalPurchases = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _range ??= getRangeByType(widget.type.name);

      final data = await _service.fetchReport(
        widget.type.name,
        _range!.start,
        _range!.end,
      );

      if (!mounted) return;

      setState(() {
        sales = List<double>.from(data['sales']);
        purchases = List<double>.from(data['purchases']);
        totalSales = data['total_sales'];
        totalPurchases = data['total_purchases'];
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memuat data: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== JUDUL =====
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.date_range),
                label: const Text('Pilih Periode'),
                onPressed: _pickDate,
              ),
              const SizedBox(width: 12),
              if (_range != null)
                Expanded(
                  child: Text(
                    '${DateFormat('dd/MM/yyyy').format(_range!.start)} - '
                    '${DateFormat('dd/MM/yyyy').format(_range!.end)}',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 16),

          // ===== GRAFIK =====
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ReportChart(
                sales: sales,
                purchases: purchases,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: 180,
                child: _summary('Penjualan', totalSales, Colors.blue),
              ),
              SizedBox(
                width: 180,
                child: _summary('Pembelian', totalPurchases, Colors.red),
              ),
              SizedBox(
                width: 180,
                child: _summary(
                  'Untung',
                  totalSales - totalPurchases,
                  Colors.green,
                ),
              ),
            ],
          ),

          const Spacer(),

          // ===== EXPORT PDF =====
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Cetak PDF'),
              onPressed: () {
                printReportPdf(
                  title: widget.title,
                  period: '${DateFormat('dd/MM/yyyy').format(_range!.start)}'
                      ' - '
                      '${DateFormat('dd/MM/yyyy').format(_range!.end)}',
                  sales: totalSales,
                  purchases: totalPurchases,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ================= PILIH TANGGAL =================
  Future<void> _pickDate() async {
    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020, 1, 1),
      lastDate: DateTime.now(),
    );

    if (result != null) {
      setState(() {
        _range = result;
        _loading = true;
      });
      await _load();
    }
  }

  // ================= CARD RINGKASAN =================
  Widget _summary(String title, int value, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text(title),
              const SizedBox(height: 6),
              Text(
                'Rp ${NumberFormat('#,###').format(value)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
