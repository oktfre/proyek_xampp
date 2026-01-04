import 'api_client.dart';

class UserService {
  final ApiClient _api = ApiClient();

  /// Ambil semua user
  Future<List<Map<String, dynamic>>> getUsers() async {
    final res = await _api.get('/users/');
    return (res.data as List).cast<Map<String, dynamic>>();
  }

  /// Tambah user baru
  Future<void> addUser(Map<String, dynamic> data) async {
    final res = await _api.post('/users/', data: data);
    if (res.statusCode != 201) {
      throw Exception('Gagal menambahkan user');
    }
  }

  Future<void> updateUser(int id, Map<String, dynamic> data) async {
    final res = await _api.put('/users/?id=$id', data: data);

    if (res.statusCode != 200) {
      throw Exception('Gagal mengupdate user');
    }
  }

  /// Hapus user
  Future<void> deleteUser(int id) async {
    final res = await _api.delete('/users/?id=$id');
    if (res.statusCode != 200) {
      throw Exception('Gagal menghapus user');
    }
  }
}
