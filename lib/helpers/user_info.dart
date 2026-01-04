import 'package:shared_preferences/shared_preferences.dart';

class UserInfo {
  static final UserInfo _instance = UserInfo._internal();
  factory UserInfo() => _instance;

  UserInfo._internal();

  // Keys
  static const String _tokenKey = 'token';
  static const String _userIdKey = 'user_id';
  static const String _usernameKey = 'username';
  static const String _roleKey = 'role';

  Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  // Token
  Future<void> setToken(String token) async {
    final prefs = await _prefs;
    await prefs.setString(_tokenKey, token);
  }

  Future<String?> getToken() async {
    final prefs = await _prefs;
    return prefs.getString(_tokenKey);
  }

  // User ID
  Future<void> setUserID(String userId) async {
    final prefs = await _prefs;
    await prefs.setString(_userIdKey, userId);
  }

  Future<String?> getUserID() async {
    final prefs = await _prefs;
    return prefs.getString(_userIdKey);
  }

  // Username
  Future<void> setUsername(String username) async {
    final prefs = await _prefs;
    await prefs.setString(_usernameKey, username);
  }

  Future<String?> getUsername() async {
    final prefs = await _prefs;
    return prefs.getString(_usernameKey);
  }

  // Role (optional, bisa kamu gunakan untuk super admin)
  Future<void> setRole(String role) async {
    final prefs = await _prefs;
    await prefs.setString(_roleKey, role);
  }

  Future<String?> getRole() async {
    final prefs = await _prefs;
    return prefs.getString(_roleKey);
  }

  // Clear semua data user
  Future<void> clear() async {
    final prefs = await _prefs;
    await prefs.remove(_tokenKey);
    await prefs.remove(_userIdKey);
    await prefs.remove(_usernameKey);
    await prefs.remove(_roleKey);
  }
}
