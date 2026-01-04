import 'package:dio/dio.dart';
import '../models/supplier_model.dart';

class SupplierService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2/pos_api',
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  /// ================= READ =================
  Future<List<SupplierModel>> fetchSuppliers() async {
    final res = await _dio.get('/supplier/index.php');

    if (res.data is! List) {
      throw Exception('Invalid response');
    }

    return (res.data as List).map((e) => SupplierModel.fromJson(e)).toList();
  }

  /// ================= CREATE =================
  Future<void> addSupplier(SupplierModel s) async {
    await _dio.post(
      '/supplier/store.php',
      data: s.toJson(),
    );
  }

  /// ================= UPDATE =================
  Future<void> updateSupplier(SupplierModel s) async {
    await _dio.post(
      '/supplier/update.php',
      data: s.toJson(),
    );
  }

  /// ================= DELETE =================
  Future<void> deleteSupplier(int id) async {
    await _dio.post(
      '/supplier/delete.php',
      data: {'id': id},
    );
  }
}
