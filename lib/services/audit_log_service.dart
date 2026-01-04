import 'api_client.dart';

class AuditLogService {
  final ApiClient _api = ApiClient();

  Future<List<Map<String, dynamic>>> getLogs() async {
    final res = await _api.get('/audit_logs/');
    return (res.data as List).cast<Map<String, dynamic>>();
  }
}
