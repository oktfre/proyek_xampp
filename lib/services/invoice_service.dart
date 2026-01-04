import 'package:dio/dio.dart';

class InvoiceService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'http://10.0.2.2/pos_api'),
  );

  Future<List> fetchInvoices() async {
    final res = await _dio.get('/invoices.php');
    return res.data;
  }

  Future<Map<String, dynamic>> fetchInvoiceDetail(int id) async {
    final res = await _dio.get('/invoice_detail.php', queryParameters: {
      'id': id,
    });
    return res.data;
  }
}
