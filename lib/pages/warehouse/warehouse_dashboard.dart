import 'package:flutter/material.dart';

class WarehouseDashboard extends StatelessWidget {
  const WarehouseDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gudang (Level 3)')),
      body: const Center(child: Text('Halaman Gudang')),
    );
  }
}
