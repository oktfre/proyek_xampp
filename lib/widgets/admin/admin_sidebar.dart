import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:toko_multi_role/pages/login_page.dart';
import 'package:toko_multi_role/services/auth_service.dart';
import 'package:toko_multi_role/widgets/account_sheet.dart';

class AdminSidebar extends StatelessWidget {
  final bool collapsed;
  final int index;
  final Function(int) onChange;
  final VoidCallback onToggle;
  final bool laporanOpen;
  final VoidCallback onToggleLaporan;

  const AdminSidebar({
    super.key,
    required this.collapsed,
    required this.index,
    required this.onChange,
    required this.onToggle,
    required this.laporanOpen,
    required this.onToggleLaporan,
  });

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().user;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: collapsed ? 56 : 220,
      color: const Color(0xFF1E293B),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          if (user != null)
            InkWell(
              onTap: () => _openAccountSheet(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: collapsed
                    ? CircleAvatar(
                        radius: 16,
                        child: Text(user['name'][0].toUpperCase()),
                      )
                    : Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            child: Text(user['name'][0].toUpperCase()),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user['name'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  user['role'],
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          SizedBox(
            height: 40,
            child: IconButton(
              constraints: const BoxConstraints(
                minWidth: 40,
                minHeight: 40,
              ),
              padding: EdgeInsets.zero,
              icon: const Icon(Icons.menu, color: Colors.white, size: 18),
              onPressed: onToggle,
            ),
          ),
          const Divider(color: Colors.white24),
          const SizedBox(height: 8),
          _item(Icons.home, 'Home', 0),
          const Divider(color: Colors.white24),
          InkWell(
            onTap: collapsed ? null : onToggleLaporan,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Row(
                mainAxisAlignment: collapsed
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  const Icon(Icons.bar_chart, color: Colors.white),
                  if (!collapsed) ...[
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Laporan',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    Icon(
                      laporanOpen ? Icons.expand_less : Icons.expand_more,
                      color: Colors.white70,
                      size: 18,
                    ),
                  ]
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: (!collapsed && laporanOpen)
                ? Column(
                    children: [
                      _subItem('Laporan Mingguan', 4),
                      _subItem('Laporan Bulanan', 5),
                      _subItem('Laporan Tahunan', 6),
                    ],
                  )
                : const SizedBox(),
          ),
          const Divider(color: Colors.white24),
          _item(Icons.receipt, 'Faktur', 2),
          _item(Icons.contacts, 'Kontak', 3),
          const Spacer(),
          const Divider(color: Colors.white24),
          _logout(context),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String text, int i) {
    return InkWell(
      onTap: () => onChange(i),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: collapsed
            ? Icon(icon, color: Colors.white)
            : Row(
                children: [
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _openAccountSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (_) => const AccountSheet(),
    );
  }

  Widget _subItem(String text, int i) {
    return InkWell(
      onTap: () => onChange(i),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(48, 10, 12, 10),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  /// TOMBOL KELUAR
  Widget _logout(BuildContext context) {
    return InkWell(
      onTap: () async {
        final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Keluar'),
            content: const Text('Yakin ingin logout?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Batal'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Keluar'),
              ),
            ],
          ),
        );

        if (ok == true) {
          context.read<AuthService>().logout();
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginPage()),
            (_) => false,
          );
        }
      },
      child: collapsed
          ? SizedBox(
              width: 56,
              height: 48,
              child: const Center(
                child: Icon(Icons.logout, color: Colors.red),
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.logout, color: Colors.red),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Keluar',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
