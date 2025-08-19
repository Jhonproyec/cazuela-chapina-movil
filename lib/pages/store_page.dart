import 'package:cazuela_chapina_movil/providers/inventario_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StorePage extends StatelessWidget {
  const StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<InventarioProvider>(context, listen: false).fetchSuppliers();
    });
    return Scaffold(
      appBar: AppBar(
        title: const Text("Combos"),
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
                  DataColumn(label: Text("Nombre Combo")),
                  DataColumn(label: Text("Descripción")),
                  DataColumn(label: Text("Disponible")),
                  DataColumn(label: Text("Acciones"))
                ],
                rows: [],  
              )
                // rows: provider.combos.map(
                //   (s) {
                //     return DataRow(cells: [
                //       DataCell(Text(s['name'].toString() ?? '')),
                //       DataCell(Text(s['description'] ?? '')),
                //       DataCell(Text('Disponible')),
                //       DataCell(
                //         IconButton(
                //           icon: const Icon(Icons.delete, color: Colors.red),
                //           onPressed: () {},
                //         ),
                //       ),
                //     ]);
                //   },
                // ).toList()),
          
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
