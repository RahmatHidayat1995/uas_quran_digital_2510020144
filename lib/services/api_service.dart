import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/surah_model.dart';

class ApiService {
  final String baseUrl = "https://equran.id/api/v2";

  Future<List<Surah>> getAllSurah() async {
    final response = await http.get(Uri.parse('$baseUrl/surat'));

    if (response.statusCode == 200) {
      List data = json.decode(response.body)['data'];
      return data.map((json) => Surah.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat daftar surah');
    }
  }

  Future<Map<String, dynamic>> getDetailSurah(int nomor) async {
  final response = await http.get(Uri.parse('$baseUrl/surat/$nomor'));
  if (response.statusCode == 200) {
    return json.decode(response.body)['data'];
  } else {
    throw Exception('Gagal memuat detail surah');
  }
}
}