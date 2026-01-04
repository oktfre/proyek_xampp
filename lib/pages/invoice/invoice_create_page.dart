/*import 'package:flutter/material.dart';

class InvoiceCreatePage extends StatefulWidget {
  const InvoiceCreatePage({super.key});

  @override
  State<InvoiceCreatePage> createState() => _InvoiceCreatePageState();
}

class _InvoiceCreatePageState extends State<InvoiceCreatePage> {
  final customerCtrl = TextEditingController();
  final List<Map<String, dynamic>> items = [];

  void _addItem() {
    setState(() {
      items.add({
        'product': 'Produk A',
        'qty': 1,
        'price': 10000,
      });
    });
  }

  int get total => items.fold(
        0,
        (sum, e) => sum + (e['qty'] * e['price']),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Faktur')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: customerCtrl,
              decoration: const InputDecoration(
                labelText: 'Nama Customer',
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text('Tambah Produk'),
              onPressed: _addItem,
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: items.map((e) {
                  return ListTile(
                    title: Text(e['product']),
                    subtitle: Text('${e['qty']} x ${e['price']}'),
                    trailing: Text('Rp ${e['qty'] * e['price']}'),
                  );
                }).toList(),
              ),
            ),
            const Divider(),
            Text(
              'TOTAL: Rp $total',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                // nanti disambung ke backend
                Navigator.pop(context);
              },
              child: const Text('Simpan Faktur'),
            ),
          ],
        ),
      ),
    );
  }
}
*/
