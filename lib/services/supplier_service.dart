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

  /// READ
  Future<List<SupplierModel>> fetchSuppliers() async {
    final res = await _dio.get('/suppliers/index.php');
    return (res.data as List).map((e) => SupplierModel.fromJson(e)).toList();
  }

  /// CREATE
  Future<void> addSupplier(SupplierModel s) async {
    await _dio.post(
      '/suppliers/store.php',
      data: {
        'name': s.name,
        'phone': s.phone,
        'email': s.email,
        'type': s.type,
      },
    );
  }

  /// UPDATE
  Future<void> updateSupplier(SupplierModel s) async {
    await _dio.post(
      '/suppliers/update.php',
      data: {
        'id': s.id,
        'name': s.name,
        'phone': s.phone,
        'email': s.email,
        'type': s.type,
      },
    );
  }

  /// DELETE
  Future<void> deleteSupplier(int id) async {
    await _dio.post(
      '/suppliers/delete.php',
      data: {'id': id},
    );
  }
}
