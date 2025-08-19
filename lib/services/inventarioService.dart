import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
class InventarioService {
  final String baseUrl = dotenv.env['API_URL']!;

  Future<List> getInventario() async {
    final response = await http.get(Uri.parse('$baseUrl/Inventories'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception("Error al obtener proveedores");
    }
  }
}
