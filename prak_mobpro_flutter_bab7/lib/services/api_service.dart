import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/film.dart';

class ApiService {
  static const String url = 'https://ghibliapi.vercel.app/films';

  Future<List<Film>> fetchFilms() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);
      return jsonData.map((e) => Film.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data');
    }
  }
}
