import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/audit_log_provider.dart';

class AuditLogPage extends StatefulWidget {
  const AuditLogPage({super.key});

  @override
  State<AuditLogPage> createState() => _AuditLogPageState();
}

class _AuditLogPageState extends State<AuditLogPage> {
  @override
  void initState() {
    super.initState();
    context.read<AuditLogProvider>().fetchLogs();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuditLogProvider>();

    return provider.loading
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: provider.logs.length,
            itemBuilder: (_, i) {
              final log = provider.logs[i];
              return ListTile(
                leading: const Icon(Icons.history),
                title: Text('${log['action']} - ${log['target']}'),
                subtitle: Text(log['actor']),
                trailing: Text(log['created_at']),
              );
            },
          );
  }
}
