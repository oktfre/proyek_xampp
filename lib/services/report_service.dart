import 'package:dio/dio.dart';

class ReportService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'http://10.0.2.2/pos_api'));

  Future<Map<String, dynamic>> fetchReport(
    String type,
    DateTime start,
    DateTime end,
  ) async {
    final res = await _dio.get(
      '/reports/reports.php',
      queryParameters: {
        'type': type,
        'start': start.toIso8601String(),
        'end': end.toIso8601String(),
      },
    );

    return res.data;
  }

  Future<Map<String, dynamic>> fetchDashboardSummary() async {
    final res = await _dio.get('/reports/summary.php');
    return res.data;
  }
}
