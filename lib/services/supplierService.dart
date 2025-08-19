import 'dart:convert';

import 'package:cazuela_chapina_movil/models/suppliersModel.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class SupplierService {
  final String baseUrl = dotenv.env['API_URL']!;

  Future<List<Map<String, dynamic>>> getSuppliers() async {
    final response =
        await http.get(Uri.parse('http://127.0.0.1:5221/api/Suppliers'));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      // Cada elemento ya es Map<String, dynamic>
      return List<Map<String, dynamic>>.from(data);
    } else {
      throw Exception("Error al obtener proveedores");
    }
  }

  Future<void> deleteSupplier(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/Suppliers/$id'));

    if (response.statusCode != 200) {
      throw Exception("Error al eliminar proveedor");
    }
  }

  Future addSupplier(supplier) async {
    final response = await http.post(
      Uri.parse('$baseUrl/Suppliers'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(supplier.toJson()),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al agregar proveedor");
    }
  }
}
