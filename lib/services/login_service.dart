import 'api_client.dart';

class LoginService {
  final ApiClient _api = ApiClient();

  /// Login ke backend
  Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final response = await _api.post(
      '/users/login.php',
      data: {
        'username': username.trim(),
        'password': password,
      },
    );

    if (response.statusCode != 200) {
      throw Exception(response.data['message'] ?? 'Login failed');
    }

    return Map<String, dynamic>.from(response.data);
  }
}
