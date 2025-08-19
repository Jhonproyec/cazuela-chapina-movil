import 'package:cazuela_chapina_movil/services/comboService.dart';
import 'package:flutter/material.dart';

class ComboProvider extends ChangeNotifier {
  final ComboService _service = ComboService();

  List _combos = [];
  bool _loading = false;

  List get combos => _combos;
  bool get loading => _loading;

  Future<void> fetchSuppliers() async {
    _loading = true;
    notifyListeners();
    _combos = await _service.getCombos();
    _loading = false;
    notifyListeners();
  }
}
