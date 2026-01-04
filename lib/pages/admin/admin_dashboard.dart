import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../report/reports_page.dart';
import 'admin_home_page.dart';
import 'admin_report_page.dart';
import 'admin_invoice_page.dart';
import 'admin_contact_page.dart';

//import '../report/report_weekly_page.dart';
//import '../report/report_monthly_page.dart';
//import '../report/report_yearly_page.dart';

import '../../widgets/admin/admin_sidebar.dart';
import '../../widgets/admin/admin_header.dart';
import '../../widgets/account_sheet.dart';

import '../../services/auth_service.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final user = context.read<AuthService>().user;
      if (user == null || user['role'] != 'admin') {
        Navigator.pushReplacementNamed(context, '/login');
      }
    });
  }

  int _index = 0;
  bool _collapsed = true;
  bool _laporanOpen = false;

  final pages = const [
    AdminHomePage(),
    AdminReportPage(),
    AdminInvoicePage(),
    AdminContactPage(),
    ReportBasePage(title: 'Laporan Mingguan', type: ReportType.weekly),
    ReportBasePage(title: 'Laporan Bulanan', type: ReportType.monthly),
    ReportBasePage(title: 'Laporan Tahunan', type: ReportType.yearly),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Row(
            children: [
              AdminSidebar(
                collapsed: _collapsed,
                index: _index,
                laporanOpen: _laporanOpen,
                onToggle: () => setState(() => _collapsed = !_collapsed),
                onToggleLaporan: () {
                  setState(() => _laporanOpen = !_laporanOpen);
                },
                onChange: (i) {
                  setState(() {
                    _index = i;
                    _collapsed = true;
                    _laporanOpen = false;
                  });
                },
              ),
              Expanded(
                child: Column(
                  children: [
                    AdminHeader(
                      onProfileTap: _openAccountSheet,
                    ),
                    Expanded(child: pages[_index]),
                  ],
                ),
              ),
            ],
          ),
          if (!_collapsed)
            Positioned.fill(
              left: 220,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  setState(() => _collapsed = true);
                },
                child: const SizedBox(),
              ),
            ),
        ],
      ),
    );
  }

  void _openAccountSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => const AccountSheet(),
    );
  }
}
