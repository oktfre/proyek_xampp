import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:toko_multi_role/models/transaction_model.dart';

import '../../services/auth_service.dart';
import '../login_page.dart';

class Product {
  final String id;
  final String name;
  final double price;

  Product({required this.id, required this.name, required this.price});
}

class CashierDashboard extends StatefulWidget {
  const CashierDashboard({super.key});

  @override
  _CashierDashboardState createState() => _CashierDashboardState();
}

class _CashierDashboardState extends State<CashierDashboard> {
  List<Product> _products = [];

  bool loading = true;

  Future loadProducts() async {
    var res = await http
        .get(Uri.parse("http://10.0.2.2/pos_api/warehouse/products.php"));

    var body = jsonDecode(res.body);

    if (body["status"] == true || body["status"] == "success") {
      setState(() {
        _products = (body["data"] as List)
            .map((e) => Product(
                  id: e["id"].toString(),
                  name: e["name"],
                  price: double.parse(e["price"].toString()),
                ))
            .toList();

        if (_products.isNotEmpty) {
          _selectedProduct = _products.first;
        }

        loading = false;
      });
    }
  }

  List<CartItem> _cart = [];
  double _total = 0.0;
  double _payment = 0.0;
  double _change = 0.0;
  final TextEditingController _paymentController = TextEditingController();
  final TextEditingController _quantityController =
      TextEditingController(text: '1');
  Product? _selectedProduct;

  final formatRupiah = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  @override
  void dispose() {
    _paymentController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _addItemToCart() {
    if (_selectedProduct == null) return;

    final quantity = int.tryParse(_quantityController.text) ?? 0;
    if (quantity <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Qty harus lebih dari 0")),
      );
      return;
    }
    final product = _selectedProduct!;
    setState(() {
      final index = _cart.indexWhere((i) => i.productId == product.id);

      if (index != -1) {
        final updatedQty = _cart[index].quantity + quantity;
        _cart[index] = _cart[index].copyWith(
          quantity: updatedQty,
          subtotal: updatedQty * product.price,
        );
      } else {
        _cart.add(CartItem(
          productId: product.id,
          productName: product.name,
          price: product.price,
          quantity: quantity,
          subtotal: product.price * quantity,
        ));
      }

      _calculateTotal();
    });
  }

  void _removeItemFromCart(String productId) {
    setState(() {
      _cart.removeWhere((item) => item.productId == productId);
      _calculateTotal();
    });
  }

  void _updateCartItem(String productId, int newQuantity) {
    setState(() {
      final index = _cart.indexWhere((item) => item.productId == productId);
      if (index != -1) {
        final item = _cart[index];
        _cart[index] = item.copyWith(
          quantity: newQuantity,
          subtotal: newQuantity * item.price,
        );
        _calculateTotal();
      }
    });
  }

  void _showEditDialog(CartItem item) {
    final editQuantityController =
        TextEditingController(text: item.quantity.toString());
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Ubah Jumlah: ${item.productName}'),
          content: TextField(
            controller: editQuantityController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Jumlah Baru'),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final newQuantity =
                    int.tryParse(editQuantityController.text) ?? 0;
                if (newQuantity > 0) {
                  _updateCartItem(item.productId, newQuantity);
                } else {
                  _removeItemFromCart(item.productId);
                }
                Navigator.of(context).pop();
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void _calculateTotal() {
    _total = _cart.fold(0.0, (sum, item) => sum + item.subtotal);
    _calculateChange(); // Recalculate change whenever total changes
  }

  void _calculateChange() {
    final paymentAmount = double.tryParse(_paymentController.text) ?? 0.0;
    setState(() {
      _payment = paymentAmount;
      _change = (_payment >= _total) ? _payment - _total : 0.0;
    });
  }

  void _showConfirmationDialog() {
    final paymentAmount = double.tryParse(_paymentController.text) ?? 0.0;
    if (paymentAmount < _total) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Pembayaran Kurang'),
          content: const Text('Jumlah yang dibayarkan tidak mencukupi.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK')),
          ],
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Konfirmasi Pesanan'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Detail Pesanan:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const Divider(),
                ..._cart.map((item) => ListTile(
                      title: Text(item.productName),
                      subtitle: Text(
                          '${item.quantity} x Rp ${item.price.toStringAsFixed(0)}'),
                      trailing: Text('Rp ${item.subtotal.toStringAsFixed(0)}'),
                    )),
                const Divider(),
                _buildSummaryRow('Total Belanja', formatRupiah.format(_total),
                    isTotal: true),
                _buildSummaryRow('Jumlah Bayar', formatRupiah.format(_payment)),
                _buildSummaryRow('Kembalian', formatRupiah.format(_change)),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close confirmation dialog
                _processPayment(); // Proceed to finalize payment
              },
              child: const Text('Konfirmasi & Cetak'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _processPayment() async {
    final url = Uri.parse("http://10.0.2.2/pos_api/transactions/checkout.php");

    final body = {
      "cashier_id": "CASH001",
      "cashier_name": "Kasir",
      "total": _total,
      "payment": _payment,
      "change": _change,
      "items": _cart
          .map((e) => {
                "productId": e.productId,
                "productName": e.productName,
                "price": e.price,
                "quantity": e.quantity,
                "subtotal": e.subtotal
              })
          .toList(),
    };

    final res = await http.post(
      url,
      body: jsonEncode(body),
      headers: {"Content-Type": "application/json"},
    );

    final data = jsonDecode(res.body);
    print(data);

    if (data["status"] == true) {
      _showSuccessDialog();
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(data["message"])));
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Transaksi Berhasil'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total: ${formatRupiah.format(_total)}'),
            Text('Bayar: ${formatRupiah.format(_payment)}'),
            Text('Kembali: ${formatRupiah.format(_change)}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _cart = [];
                _total = 0;
                _payment = 0;
                _change = 0;
                _paymentController.clear();
                _quantityController.text = "1";
              });
              Navigator.of(context).pop();
            },
            child: const Text('Transaksi Baru'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Kasir Milestone'),
          backgroundColor: Colors.green[700],
          leading: IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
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
          ),
        ),
        body: loading
            ? const Center(child: CircularProgressIndicator())
            : _products.isEmpty
                ? const Center(child: Text("Produk tidak tersedia"))
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildAddItemForm(),
                        const SizedBox(height: 20),
                        _buildDataTable(),
                        const SizedBox(height: 20),
                        _buildSummary(),
                      ],
                    ),
                  ));
  }

  Widget _buildAddItemForm() {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        //child: SingleChildScrollView(
        //scrollDirection: Axis.horizontal,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            DropdownButtonFormField<Product>(
              value: _selectedProduct,
              items: _products.map((product) {
                return DropdownMenuItem<Product>(
                  value: product,
                  child: Text(product.name),
                );
              }).toList(),
              onChanged: (Product? newValue) {
                setState(() {
                  _selectedProduct = newValue;
                });
              },
              decoration: const InputDecoration(
                labelText: "Pilih Produk",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                SizedBox(
                  width: 80,
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Qty'),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: _addItemToCart,
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text('Tambah'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    //);
  }

  Widget _buildDataTable() {
    return Scrollbar(
      thumbVisibility: true,
      trackVisibility: true,
      child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(Colors.green[100]),
              columns: const [
                DataColumn(label: Text('Nama Barang')),
                DataColumn(label: Text('Qty'), numeric: true),
                DataColumn(label: Text('Harga'), numeric: true),
                DataColumn(label: Text('Subtotal'), numeric: true),
                DataColumn(label: Text('Aksi')),
              ],
              rows: _cart.map((item) {
                return DataRow(
                  cells: [
                    DataCell(Text(item.productName)),
                    DataCell(Text(item.quantity.toString())),
                    DataCell(Text(formatRupiah.format(item.price))),
                    DataCell(Text(formatRupiah.format(item.subtotal))),
                    DataCell(
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () => _showEditDialog(item),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline,
                                color: Colors.red),
                            onPressed: () =>
                                _removeItemFromCart(item.productId),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
              border: TableBorder.all(
                color: Colors.grey[400]!,
                borderRadius: BorderRadius.circular(4),
              ),
              dataRowHeight: 40,
              headingRowHeight: 48,
            ),
          )),
    );
  }

  Widget _buildSummary() {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSummaryRow('Total Belanja', formatRupiah.format(_total),
                isTotal: true),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  const Expanded(
                      flex: 2,
                      child:
                          Text('Jumlah Bayar', style: TextStyle(fontSize: 16))),
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: _paymentController,
                      textAlign: TextAlign.right,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                          prefixText: 'Rp ', border: OutlineInputBorder()),
                      onChanged: (value) => _calculateChange(),
                    ),
                  ),
                ],
              ),
            ),
            _buildSummaryRow('Kembalian', formatRupiah.format(_change)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _cart.isEmpty ? null : _showConfirmationDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: const Text('PROSES & CETAK STRUK'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
