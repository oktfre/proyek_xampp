import 'package:flutter/material.dart';
import '../utils/helpers.dart';
import '../utils/validators.dart';
import '../theme/colors.dart';

class PaymentDialog extends StatefulWidget {
  final double total;

  const PaymentDialog({super.key, required this.total});

  @override
  _PaymentDialogState createState() => _PaymentDialogState();
}

class _PaymentDialogState extends State<PaymentDialog> {
  final _paymentController = TextEditingController();
  double _change = 0.0;
  bool _isPaymentValid = false;

  @override
  void initState() {
    super.initState();
    _paymentController.addListener(_calculateChange);
  }

  void _calculateChange() {
    final payment = double.tryParse(_paymentController.text) ?? 0;
    final change = CalculationHelper.calculateChange(widget.total, payment);
    final isValid = CalculationHelper.isPaymentSufficient(
      widget.total,
      payment,
    );

    setState(() {
      _change = change;
      _isPaymentValid = isValid;
    });
  }

  void _completePayment() {
    if (!_isPaymentValid) return;

    final payment = double.parse(_paymentController.text);
    Navigator.of(context).pop({'payment': payment, 'change': _change});
  }

  void _quickPayment(double amount) {
    _paymentController.text = amount.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Pembayaran'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Total Amount
            Card(
              color: AppColors.primaryLight,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.receipt, color: Colors.white),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Total Pembayaran',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                          Text(
                            FormatHelper.formatCurrency(widget.total),
                            style: TextStyle(
                              fontSize: 20,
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
            SizedBox(height: 20),

            // Payment Input
            TextFormField(
              controller: _paymentController,
              decoration: InputDecoration(
                labelText: 'Jumlah Pembayaran',
                prefixText: 'Rp ',
                border: OutlineInputBorder(),
                errorText:
                    _paymentController.text.isNotEmpty && !_isPaymentValid
                    ? 'Pembayaran kurang'
                    : null,
              ),
              keyboardType: TextInputType.number,
              validator: (value) =>
                  Validators.validatePayment(value, widget.total),
            ),
            SizedBox(height: 16),

            // Quick Payment Buttons
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickPaymentButton(widget.total.ceilToDouble()),
                _buildQuickPaymentButton((widget.total * 1.1).ceilToDouble()),
                _buildQuickPaymentButton((widget.total * 1.25).ceilToDouble()),
                _buildQuickPaymentButton((widget.total * 1.5).ceilToDouble()),
                _buildQuickPaymentButton(50000),
                _buildQuickPaymentButton(100000),
              ],
            ),
            SizedBox(height: 20),

            // Change Display
            if (_paymentController.text.isNotEmpty)
              Card(
                color: _isPaymentValid
                    ? AppColors.successLight
                    : AppColors.errorLight,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        _isPaymentValid ? Icons.check_circle : Icons.error,
                        color: _isPaymentValid
                            ? AppColors.success
                            : AppColors.error,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isPaymentValid ? 'Kembalian' : 'Kekurangan',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            Text(
                              FormatHelper.formatCurrency(_change.abs()),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: _isPaymentValid
                                    ? AppColors.success
                                    : AppColors.error,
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
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Batal'),
        ),
        ElevatedButton(
          onPressed: _isPaymentValid ? _completePayment : null,
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
          child: Text('PROSES'),
        ),
      ],
    );
  }

  Widget _buildQuickPaymentButton(double amount) {
    return ActionChip(
      label: Text(FormatHelper.formatCurrency(amount)),
      onPressed: () => _quickPayment(amount),
      backgroundColor: AppColors.primaryLight,
      labelStyle: TextStyle(color: Colors.white),
    );
  }

  @override
  void dispose() {
    _paymentController.removeListener(_calculateChange);
    _paymentController.dispose();
    super.dispose();
  }
}
