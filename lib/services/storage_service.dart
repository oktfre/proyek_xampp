import 'dart:io';
import 'package:dio/dio.dart';

class StorageService {
  final Dio _dio = Dio();

  /// Upload file ke server (Cloudinary, imgBB, atau server backend sendiri)
  Future<String> uploadFile(File file, String uploadUrl) async {
    try {
      final fileName = file.path.split('/').last;

      final formData = FormData.fromMap({
        "file": await MultipartFile.fromFile(file.path, filename: fileName),
      });

      final response = await _dio.post(uploadUrl, data: formData);

      // Sesuaikan key berdasarkan response server Anda
      // Misalnya di Cloudinary: response.data["secure_url"]
      return response.data["url"] ?? response.data["secure_url"];
    } catch (e) {
      throw Exception("Gagal upload file: $e");
    }
  }

  /// Hapus file berdasarkan URL (jika server menyediakan endpoint delete)
  Future<void> deleteFile(String deleteEndpoint, String fileId) async {
    try {
      await _dio.delete("$deleteEndpoint/$fileId");
    } catch (e) {
      throw Exception("Gagal menghapus file: $e");
    }
  }
}
