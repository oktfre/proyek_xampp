import 'package:flutter/material.dart';
import 'base_user_page.dart';

class CashierPage extends StatelessWidget {
  const CashierPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseUserPage(
      title: 'Akun Kasir',
      role: 'cashier',
    );
  }
}
