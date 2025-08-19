import 'package:cazuela_chapina_movil/models/suppliersModel.dart';
import 'package:cazuela_chapina_movil/services/supplierService.dart';
import 'package:flutter/material.dart';

class SupplierProvider extends ChangeNotifier {
  final SupplierService _service = SupplierService();

  List _suppliers = [];
  bool _loading = false;

  List get suppliers => _suppliers;
  bool get loading => _loading;

  Future<void> fetchSuppliers() async {
    _loading = true;
    notifyListeners();
    _suppliers = await _service.getSuppliers();
    _loading = false;
    notifyListeners();
  }

  Future<void> deleteSupplier(int id) async {
    await _service.deleteSupplier(id);
    _suppliers.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  Future<void> addSupplier(supplier) async {
    final newSupplier = await _service.addSupplier(supplier);
    _suppliers.add(newSupplier);
    notifyListeners();
  }
}
