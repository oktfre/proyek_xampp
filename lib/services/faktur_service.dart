import 'dart:io';
import 'package:dio/dio.dart';
import '../models/faktur_model.dart';

class FakturService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://10.0.2.2/pos_api',
      headers: {
        'Accept': 'application/json',
      },
    ),
  );

  Future<List<FakturModel>> getByType(String type) async {
    final res = await _dio.get(
      '/faktur/faktur_list.php',
      queryParameters: {'type': type},
    );

    final data = res.data['data'] as List;
    return data.map((e) => FakturModel.fromJson(e)).toList();
  }

  Future<void> upload({
    required String title,
    required String description,
    required String type,
    required File imageFile,
  }) async {
    final formData = FormData.fromMap({
      'title': title,
      'description': description,
      'type': type,
      'image': await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.path.split('/').last,
      )
    });

    await _dio.post(
      '/faktur/upload.php',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
  }

  Future<void> delete(int id) async {
    await _dio.get('/faktur/delete.php', queryParameters: {
      'id': id,
    });
  }
}
