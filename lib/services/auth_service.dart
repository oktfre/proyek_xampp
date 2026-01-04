import 'package:flutter/material.dart';
import '../services/api_client.dart';

class AuthService extends ChangeNotifier {
  
  Map<String, dynamic>? _user;

  Map<String, dynamic>? get user => _user;

  void setUser(Map<String, dynamic> data) {
    _user = data;
    notifyListeners();
  }

  Future<void> ensureUserLoaded() async {
    if (_user == null) return;

    if (_user!['name'] != null && _user!['role'] != null) return;

    final id = _user!['id'];
    final res = await ApiClient().get('/users?id=$id');
    _user = Map<String, dynamic>.from(res.data);
    notifyListeners();
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
