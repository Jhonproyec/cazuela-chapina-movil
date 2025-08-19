import 'package:cazuela_chapina_movil/providers/supplier_provider.dart';
import 'package:cazuela_chapina_movil/widgets/custom_input.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SuppliersPage extends StatelessWidget {
  const SuppliersPage({super.key});

  @override 
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SupplierProvider>(context, listen: false).fetchSuppliers();
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text("Proveedores"),
      ),
      body: Consumer<SupplierProvider>(
        builder: (context, provider, child) {
          if (provider.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.suppliers.isEmpty) {
            return const Center(
              child: Text("No hay proveedores registrados"),
            );
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
                columns: const [
                  DataColumn(label: Text("NIT")),
                  DataColumn(label: Text("Nombre")),
                  DataColumn(label: Text("Correo")),
                  DataColumn(label: Text("Teléfono")),
                  DataColumn(label: Text("Dirección")),
                  DataColumn(label: Text("Acciones")),
                ],
                rows: provider.suppliers.map((s) {
                  return DataRow(cells: [
                    DataCell(Text(s['nit'].toString() ?? '')),
                    DataCell(Text(s['name'] ?? '')),
                    DataCell(Text(s['email'] ?? '')),
                    DataCell(Text(s['phone'].toString() ?? '')),
                    DataCell(Text(s['address'] ?? '')),
                    DataCell(
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          Provider.of<SupplierProvider>(context, listen: false)
                              .deleteSupplier(s.id);
                        },
                      ),
                    ),
                  ]);
                }).toList()),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  
  }

  void _showAddDialog(BuildContext context) {
    final nitController = TextEditingController();
    final nombreController = TextEditingController();
    final correoController = TextEditingController();
    final telefonoController = TextEditingController();
    final direccionController = TextEditingController();

    // FocusNodes para evitar problemas de Web
    final nitFocus = FocusNode();
    final nombreFocus = FocusNode();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Agregar Proveedor"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              CustomInput(
                label: "NIT",
                controller: nitController,
                type: TextInputType.number,
                focusNode: nitFocus, // asignamos el FocusNode
              ),
              const SizedBox(height: 10),
              CustomInput(
                label: "Nombre",
                controller: nombreController,
                focusNode: nombreFocus,
              ),
              const SizedBox(height: 10),
              CustomInput(
                label: "Correo",
                controller: correoController,
                type: TextInputType.emailAddress,
              ),
              const SizedBox(height: 10),
              CustomInput(
                label: "Teléfono",
                controller: telefonoController,
                type: TextInputType.number,
              ),
              const SizedBox(height: 10),
              CustomInput(
                label: "Dirección",
                controller: direccionController,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            onPressed: () {
              final supplier = (
                id: 0, // backend genera
                nit: nitController.text,
                nombre: nombreController.text,
                correo: correoController.text,
                telefono: telefonoController.text,
                direccion: direccionController.text,
              );

              Provider.of<SupplierProvider>(context, listen: false)
                  .addSupplier(supplier);
              Navigator.pop(context);
            },
            child: const Text("Guardar"),
          ),
        ],
      ),
    );

    // Retardamos el foco para que no rompa en Web
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusScope.of(context).requestFocus(nitFocus);
    });
  }
}
