import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'services/auth_service.dart';
import 'services/login_service.dart';
import 'services/product_service.dart';

import 'pages/login_page.dart';
import 'pages/superadmin/superadmin_dashboard.dart';
import 'pages/admin/admin_dashboard.dart';
import 'pages/warehouse/warehouse_dashboard.dart';
import 'pages/cashier/cashier_dashboard.dart';

import 'providers/user_provider.dart';
import 'providers/audit_log_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthService()),
        Provider(create: (_) => LoginService()),
        ChangeNotifierProvider(create: (_) => ProductService()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => AuditLogProvider()),
      ],
      child: MaterialApp(
        title: 'Toko',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: Colors.blue,
          useMaterial3: true,
        ),
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginPage(),
          '/superadmin': (_) => const SuperAdminDashboard(),
          '/admin': (_) => const AdminDashboard(),
          '/warehouse': (_) => const WarehouseDashboard(),
          '/cashier': (_) => const CashierDashboard(),
        },
      ),
    );
  }
}
