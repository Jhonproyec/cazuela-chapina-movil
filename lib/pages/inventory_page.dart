import 'package:cazuela_chapina_movil/providers/inventario_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class InventoryPage extends StatelessWidget {
  const InventoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<InventarioProvider>(context, listen: false).fetchSuppliers();
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inventario"),
      ),
      body: Consumer<InventarioProvider>(
        builder: (context, provider, child) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.inventarios.isEmpty) {
            return const Center(
              child: Text("No hay proveedores registrados"),
            );
          }

          return SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                columns: const [
                  DataColumn(label: Text("Nombre")),
                  DataColumn(label: Text("Proveedor")),
                  DataColumn(label: Text("Stock")),
                  DataColumn(label: Text("Acciones"))
                ],
              rows: provider.inventarios.map(
                (s) {
                  final stock = '${s['stock']} - ${s['unitMeasurementName']}';
                  return DataRow(cells: [
                    DataCell(Text(s['name'].toString() ?? '')),
                    DataCell(Text(s['supplierName'] ?? '')),
                    DataCell(Text(stock)),
                    DataCell(
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {},
                      ),
                    ),
                  ]);
                },
              ).toList()),

              );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
