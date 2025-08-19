import 'package:cazuela_chapina_movil/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cazuela_chapina_movil/pages/combos_page.dart';
import 'package:cazuela_chapina_movil/pages/dashboard_page.dart';
import 'package:cazuela_chapina_movil/pages/inventory_page.dart';
import 'package:cazuela_chapina_movil/pages/store_page.dart';
import 'package:cazuela_chapina_movil/pages/suppliers_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Widget> _pages = const [
    ComboPage(),
    DashboardPage(),
    SuppliersPage(),
    InventoryPage(),
  ];



  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<NavigationProvider>(context);
    return Scaffold(
      body: IndexedStack(
        index: provider.currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: provider.currentIndex,
        type:  BottomNavigationBarType.fixed,
        onTap: (index) => provider.setIndex(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.fastfood), label: 'Combos'),
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Proveedores'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'Inventario'),
        ],
      ),
    );
  }
}