import 'package:flutter/material.dart';
import '../services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _service = UserService();

  List<Map<String, dynamic>> _users = [];
  bool _loading = false;

  List<Map<String, dynamic>> get users => _users;
  bool get isLoading => _loading;

  /// Load semua user
  Future<void> fetchUsers() async {
    _loading = true;
    notifyListeners();

    try {
      _users = await _service.getUsers();
    } catch (_) {}

    _loading = false;
    notifyListeners();
  }

  /// Filter berdasarkan role
  List<Map<String, dynamic>> usersByRole(String role) {
    return _users.where((u) => u['role'] == role).toList();
  }

  /// Tambah user
  Future<void> addUser(Map<String, dynamic> data) async {
    await _service.addUser(data);
    await fetchUsers();
  }

  Future<void> updateUser(int id, Map<String, dynamic> data) async {
    await _service.updateUser(id, data);
    await fetchUsers();
  }

  /// Hapus user
  Future<void> deleteUser(int id) async {
    await _service.deleteUser(id);
    await fetchUsers();
  }
}
