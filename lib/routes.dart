import 'package:cazuela_chapina_movil/pages/combos_page.dart';
import 'package:cazuela_chapina_movil/pages/dashboard_page.dart';
import 'package:cazuela_chapina_movil/pages/inventory_page.dart';
import 'package:cazuela_chapina_movil/pages/store_page.dart';
import 'package:cazuela_chapina_movil/pages/suppliers_page.dart';
import 'package:flutter/material.dart';

final Map<String, WidgetBuilder> appRouter = {
  '/dashboard': (context) => const DashboardPage(),
  '/tienda': (context) => const StorePage(),
  '/combos': (context) => const ComboPage(),
  '/suppliers': (context) => const SuppliersPage(),
  '/inventory': (context) => const InventoryPage()
};