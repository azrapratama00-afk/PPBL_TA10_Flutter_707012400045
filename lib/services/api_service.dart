import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/catatan.dart';

class ApiService {
  // Ganti dengan URL Vercel milik kamu setelah deployment
  static const String baseUrl = 'https://dailynotelaravel707012400045.vercel.app/api';

  static Map<String, String> get headers => {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  // Mengambil semua catatan
  static Future<List<Catatan>> getCatatan() async {
    final response = await http
        .get(Uri.parse('$baseUrl/catatan'), headers: headers)
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      final List data = result['data'];

      return data.map((item) => Catatan.fromJson(item)).toList();
    }

    throw Exception('Gagal mengambil data catatan');
  }

  // Mengambil detail catatan
  static Future<Catatan> getDetail(int id) async {
    final response = await http
        .get(Uri.parse('$baseUrl/catatan/$id'), headers: headers)
        .timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);

      return Catatan.fromJson(result['data']);
    }

    throw Exception('Gagal mengambil detail catatan');
  }

  // Menambahkan catatan
  static Future<void> tambahCatatan({
    required String judul,
    required String isi,
    required String tanggal,
    required String kategori,
  }) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/catatan'),
          headers: headers,
          body: jsonEncode({
            'judul': judul,
            'isi': isi,
            'tanggal': tanggal,
            'kategori': kategori,
          }),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode != 201) {
      throw Exception('Gagal menambahkan catatan: ${response.body}');
    }
  }

  // Memperbarui catatan
  static Future<void> updateCatatan({
    required int id,
    required String judul,
    required String isi,
    required String tanggal,
    required String kategori,
  }) async {
    final response = await http
        .put(
          Uri.parse('$baseUrl/catatan/$id'),
          headers: headers,
          body: jsonEncode({
            'judul': judul,
            'isi': isi,
            'tanggal': tanggal,
            'kategori': kategori,
          }),
        )
        .timeout(const Duration(seconds: 30));

    if (response.statusCode != 200) {
      throw Exception('Gagal memperbarui catatan: ${response.body}');
    }
  }

  // Menghapus catatan
  static Future<void> hapusCatatan(int id) async {
    final response = await http
        .delete(Uri.parse('$baseUrl/catatan/$id'), headers: headers)
        .timeout(const Duration(seconds: 30));

    if (response.statusCode != 204) {
      throw Exception('Gagal menghapus catatan');
    }
  }
}
