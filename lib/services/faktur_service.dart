import 'package:dio/dio.dart';

class FakturService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'http://10.0.2.2/pos_api',
  ));

  Future<List<dynamic>> fetchFakturs({
    DateTime? start,
    DateTime? end,
  }) async {
    final res = await _dio.get(
      '/faktur/faktur_list.php',
      queryParameters: {
        if (start != null) 'start': start.toIso8601String(),
        if (end != null) 'end': end.toIso8601String(),
      },
    );

    return res.data;
  }
}
