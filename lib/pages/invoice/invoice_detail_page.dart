import 'package:flutter/material.dart';
import '../../services/invoice_service.dart';

class InvoiceDetailPage extends StatelessWidget {
  final int invoiceId;

  const InvoiceDetailPage({super.key, required this.invoiceId});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: InvoiceService().fetchInvoiceDetail(invoiceId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final data = snapshot.data!;
        final items = data['items'] as List;

        return Scaffold(
          appBar: AppBar(title: Text(data['invoice_no'])),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Customer: ${data['customer_name']}'),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView(
                    children: items.map((e) {
                      return ListTile(
                        title: Text(e['product_name']),
                        subtitle: Text('${e['qty']} x ${e['price']}'),
                        trailing: Text('Rp ${e['subtotal']}'),
                      );
                    }).toList(),
                  ),
                ),
                const Divider(),
                Text(
                  'TOTAL: Rp ${data['total']}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
