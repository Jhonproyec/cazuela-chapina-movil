import 'package:cazuela_chapina_movil/services/inventarioService.dart';
import 'package:flutter/material.dart';

class InventarioProvider extends ChangeNotifier {
  final InventarioService _service = InventarioService();

  List _inventarios = [];
  bool _loading = false;

  List get inventarios => _inventarios;
  bool get loading => _loading;

  Future<void> fetchSuppliers() async {
    _loading = true;
    notifyListeners();
    _inventarios = await _service.getInventario();
    _loading = false;
    notifyListeners();
  }
}
