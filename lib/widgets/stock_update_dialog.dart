import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../services/product_service.dart';
import '../theme/colors.dart';

class StockUpdateDialog extends StatefulWidget {
  final Product product;

  const StockUpdateDialog({super.key, required this.product});

  @override
  _StockUpdateDialogState createState() => _StockUpdateDialogState();
}

class _StockUpdateDialogState extends State<StockUpdateDialog> {
  final _formKey = GlobalKey<FormState>();
  final _operationController = TextEditingController(text: '0');
  StockOperation _selectedOperation = StockOperation.add;
  bool _isLoading = false;

  static const int _lowStockThreshold = 5; // batas stok rendah

  Future<void> _updateStock() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final productService = context.read<ProductService>();
    final currentStock = widget.product.stock;
    final operationValue = int.parse(_operationController.text);

    try {
      int newStock;
      switch (_selectedOperation) {
        case StockOperation.add:
          newStock = currentStock + operationValue;
          break;
        case StockOperation.subtract:
          newStock = currentStock - operationValue;
          if (newStock < 0) {
            throw Exception('Stock tidak boleh negatif');
          }
          break;
        case StockOperation.set:
          newStock = operationValue;
          break;
      }

      await productService.updateStock(widget.product.id, newStock);
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Update Stock ${widget.product.name}'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Current Stock
              Card(
                color: AppColors.lightGrey,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.inventory_2, color: AppColors.primary),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Stock Saat Ini',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Text(
                            widget.product.stock.toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Operation Selection
              DropdownButtonFormField<StockOperation>(
                initialValue: _selectedOperation,
                decoration: const InputDecoration(
                  labelText: 'Operasi',
                  border: OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: StockOperation.add,
                    child: Row(
                      children: [
                        Icon(Icons.add, color: AppColors.success),
                        const SizedBox(width: 8),
                        const Text('Tambah Stock'),
                      ],
                    ),
                  ),
                  DropdownMenuItem(
                    value: StockOperation.subtract,
                    child: Row(
                      children: [
                        Icon(Icons.remove, color: AppColors.warning),
                        const SizedBox(width: 8),
                        const Text('Kurangi Stock'),
                      ],
                    ),
                  ),
                  DropdownMenuItem(
                    value: StockOperation.set,
                    child: Row(
                      children: [
                        Icon(Icons.edit, color: AppColors.info),
                        const SizedBox(width: 8),
                        const Text('Set Stock Manual'),
                      ],
                    ),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedOperation = value);
                  }
                },
              ),
              const SizedBox(height: 16),

              // Operation Value
              TextFormField(
                controller: _operationController,
                decoration: InputDecoration(
                  labelText: _getOperationLabel(),
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}), // update preview
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nilai harus diisi';
                  }
                  final numValue = int.tryParse(value);
                  if (numValue == null) {
                    return 'Harus berupa angka';
                  }
                  if (numValue < 0) {
                    return 'Tidak boleh negatif';
                  }
                  if (_selectedOperation == StockOperation.subtract &&
                      numValue > widget.product.stock) {
                    return 'Tidak boleh lebih dari stock saat ini';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Preview
              if (_operationController.text.isNotEmpty)
                Card(
                  color: _getPreviewColor(),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(_getPreviewIcon(), color: Colors.white),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Stock Baru',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                _calculateNewStock().toString(),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _updateStock,
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
          child: _isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text('Update Stock'),
        ),
      ],
    );
  }

  String _getOperationLabel() {
    switch (_selectedOperation) {
      case StockOperation.add:
        return 'Jumlah yang ditambah';
      case StockOperation.subtract:
        return 'Jumlah yang dikurangi';
      case StockOperation.set:
        return 'Stock baru';
    }
  }

  int _calculateNewStock() {
    final currentStock = widget.product.stock;
    final operationValue = int.tryParse(_operationController.text) ?? 0;

    switch (_selectedOperation) {
      case StockOperation.add:
        return currentStock + operationValue;
      case StockOperation.subtract:
        return currentStock - operationValue;
      case StockOperation.set:
        return operationValue;
    }
  }

  Color _getPreviewColor() {
    final newStock = _calculateNewStock();
    if (newStock == 0) {
      return AppColors.error;
    } else if (newStock <= _lowStockThreshold) {
      return AppColors.warning;
    } else {
      return AppColors.success;
    }
  }

  IconData _getPreviewIcon() {
    final newStock = _calculateNewStock();
    if (newStock == 0) {
      return Icons.error;
    } else if (newStock <= _lowStockThreshold) {
      return Icons.warning;
    } else {
      return Icons.check_circle;
    }
  }

  @override
  void dispose() {
    _operationController.dispose();
    super.dispose();
  }
}

enum StockOperation { add, subtract, set }
