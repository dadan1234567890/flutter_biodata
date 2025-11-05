import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Ganti alamat sesuai kebutuhan
  final String baseUrl = "http://10.229.198.253/api_biodata"; 
  // Jika pakai HP fisik, ganti jadi IP laptop
  // contoh: final String baseUrl = "http://10.229.198.253/api_biodata";

  Future<List<dynamic>> getBiodata() async {
    final response = await http.get(Uri.parse("$baseUrl/get_biodata.php"));
    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Gagal mengambil data biodata");
    }
  }
}
