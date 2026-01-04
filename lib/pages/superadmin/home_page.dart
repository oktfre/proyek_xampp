import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserProvider>();

    final admin = provider.usersByRole('admin').length;
    final gudang = provider.usersByRole('warehouse').length;
    final kasir = provider.usersByRole('cashier').length;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _card('Admin', admin, Icons.admin_panel_settings),
          _card('Gudang', gudang, Icons.warehouse),
          _card('Kasir', kasir, Icons.point_of_sale),
        ],
      ),
    );
  }

  Widget _card(String title, int value, IconData icon) {
    return Card(
      elevation: 4,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 40),
            const SizedBox(height: 8),
            Text(title),
            Text(
              value.toString(),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
