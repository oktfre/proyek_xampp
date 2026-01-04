import 'package:flutter/material.dart';
import '../../widgets/app_sidebar.dart';
import 'home_page.dart';
import 'admin_page.dart';
import 'warehouse_page.dart';
import 'cashier_page.dart';
import 'audit_log_page.dart';

class SuperAdminDashboard extends StatefulWidget {
  const SuperAdminDashboard({super.key});

  @override
  State<SuperAdminDashboard> createState() => _SuperAdminDashboardState();
}

class _SuperAdminDashboardState extends State<SuperAdminDashboard> {
  int _selectedIndex = 0;

  final _pages = const [
    HomePage(),
    AdminPage(),
    WarehousePage(),
    CashierPage(),
    AuditLogPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Super Admin'),
      ),
      drawer: AppSidebar(
        selectedIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
          Navigator.pop(context);
        },
        onLogout: () {
          Navigator.pushReplacementNamed(context, '/login');
        },
      ),
      body: _pages[_selectedIndex],
    );
  }
}
