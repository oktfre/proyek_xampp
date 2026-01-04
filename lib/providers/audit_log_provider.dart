import 'package:flutter/material.dart';
import '../services/audit_log_service.dart';

class AuditLogProvider extends ChangeNotifier {
  final _service = AuditLogService();

  List<Map<String, dynamic>> logs = [];
  bool loading = false;

  Future<void> fetchLogs() async {
    loading = true;
    notifyListeners();

    logs = await _service.getLogs();

    loading = false;
    notifyListeners();
  }
}
