import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ComboService {
  final String baseUrl = dotenv.env['API_URL']!;

  Future<List> getCombos() async {
    final response = await http.get(Uri.parse('$baseUrl/Comboes'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception("Error al obtener proveedores");
    }
  }
}
