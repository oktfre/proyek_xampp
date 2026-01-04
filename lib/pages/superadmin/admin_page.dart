import 'package:flutter/material.dart';
import 'base_user_page.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseUserPage(
      title: 'Akun Admin',
      role: 'admin',
    );
  }
}
