class Transaction {
  final String id;
  final String cashierId;
  final String cashierName;
  final List<CartItem> items;
  final double total;
  final double payment;
  final double change;
  final DateTime date;
  final String status;

  Transaction({
    required this.id,
    required this.cashierId,
    required this.cashierName,
    required this.items,
    required this.total,
    required this.payment,
    required this.change,
    required this.date,
    this.status = 'completed',
  });

  Map<String, dynamic> toMap() {
    return {
      'id':
          id, // MockAPI biasanya juga punya id sendiri, tapi ini tetap dikirim kalau perlu
      'cashierId': cashierId,
      'cashierName': cashierName,
      'items': items.map((item) => item.toMap()).toList(),
      'total': total,
      'payment': payment,
      'change': change,
      // Simpan tanggal sebagai timestamp (ms) supaya sama dengan kode awal kamu
      'date': date.millisecondsSinceEpoch,
      'status': status,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    // Helper aman untuk list items
    final rawItems = (map['items'] as List<dynamic>? ?? []);

    return Transaction(
      id: map['id']?.toString() ?? '',
      cashierId: map['cashierId']?.toString() ?? '',
      cashierName: map['cashierName']?.toString() ?? '',
      items: rawItems
          .map((x) => CartItem.fromMap(x as Map<String, dynamic>))
          .toList(),
      total: _toDouble(map['total']),
      payment: _toDouble(map['payment']),
      change: _toDouble(map['change']),
      date: _parseDate(map['date']),
      status: map['status']?.toString() ?? 'completed',
    );
  }

  /// Convert berbagai tipe (int/double/String) ke double aman
  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  /// Parse tanggal dari timestamp (ms) atau string
  static DateTime _parseDate(dynamic value) {
    if (value == null) return DateTime.now();

    // Kalau integer (timestamp ms)
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }

    // Kalau string angka
    if (value is String && int.tryParse(value) != null) {
      return DateTime.fromMillisecondsSinceEpoch(int.parse(value));
    }

    // Kalau ISO string
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }

    return DateTime.now();
  }
}

class CartItem {
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final double subtotal;

  CartItem({
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.subtotal,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'price': price,
      'quantity': quantity,
      'subtotal': subtotal,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      productId: map['productId']?.toString() ?? '',
      productName: map['productName']?.toString() ?? '',
      price: Transaction._toDouble(map['price']),
      quantity: (map['quantity'] is int)
          ? map['quantity'] as int
          : int.tryParse(map['quantity']?.toString() ?? '') ?? 0,
      subtotal: Transaction._toDouble(map['subtotal']),
    );
  }

  CartItem copyWith({
    int? quantity,
    double? subtotal,
  }) {
    return CartItem(
      productId: productId,
      productName: productName,
      price: price,
      quantity: quantity ?? this.quantity,
      subtotal: subtotal ?? this.subtotal,
    );
  }
}
