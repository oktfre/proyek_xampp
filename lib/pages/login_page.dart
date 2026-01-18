import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/login_service.dart';
import '../services/auth_service.dart';

import 'admin/admin_dashboard.dart';
import 'superadmin/superadmin_dashboard.dart';
import 'cashier/cashier_dashboard.dart';
import 'warehouse/warehouse_dashboard.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  Widget build(BuildContext context) {
    debugPrint('LOGIN SERVICE => ${context.read<LoginService>()}');
    debugPrint('AUTH SERVICE => ${context.read<AuthService>()}');
    return Scaffold(
        body: Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 69, 121, 184),
            Color.fromARGB(255, 25, 46, 62),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: SizedBox(
          width: 360,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Login',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _username,
                    decoration: const InputDecoration(labelText: 'Username'),
                  ),
                  TextField(
                    controller: _password,
                    decoration: const InputDecoration(labelText: 'Password'),
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),
                  if (_error != null)
                    Text(_error!, style: const TextStyle(color: Colors.red)),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _loading ? null : _login,
                    child: _loading
                        ? const CircularProgressIndicator()
                        : const Text('Login'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final data = await context.read<LoginService>().login(
            _username.text,
            _password.text,
          );

      // simpan user ke auth_service
      context.read<AuthService>().setUser(data);

      await context.read<AuthService>().ensureUserLoaded();

      // ===== ROUTING BERDASARKAN ROLE =====
      final role = data['role'];

      Widget page;
      switch (role) {
        case 'superadmin':
          page = const SuperAdminDashboard();
          break;
        case 'admin':
          page = const AdminDashboard();
          break;
        case 'cashier':
          page = const CashierDashboard();
          break;
        case 'warehouse':
          page = const WarehouseDashboard();
          break;
        default:
          throw Exception('Role tidak dikenali');
      }

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => page),
        (route) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      setState(() => _loading = false);
    }
  }
}
