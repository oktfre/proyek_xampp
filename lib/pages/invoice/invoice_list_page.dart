import 'package:flutter/material.dart';
import '../../services/invoice_service.dart';
import 'invoice_detail_page.dart';

class InvoiceListPage extends StatelessWidget {
  const InvoiceListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: InvoiceService().fetchInvoices(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final invoices = snapshot.data as List;

        return ListView.builder(
          itemCount: invoices.length,
          itemBuilder: (context, i) {
            final inv = invoices[i];
            return Card(
              child: ListTile(
                title: Text(inv['invoice_no']),
                subtitle: Text(inv['customer_name']),
                trailing: Text('Rp ${inv['total']}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => InvoiceDetailPage(invoiceId: inv['id']),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
