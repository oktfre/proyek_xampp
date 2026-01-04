import 'package:flutter/material.dart';
import 'base_user_page.dart';

class WarehousePage extends StatelessWidget {
  const WarehousePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseUserPage(
      title: 'Akun Gudang',
      role: 'warehouse',
    );
  }
}
