class Product {
  final String id;
  final String name;
  final int price;
  final int stock;
  final bool isActive;
  final String? barcode;
  final String? category;
  final int? createdAt; // timestamp (ms)
  final int? updatedAt; // timestamp (ms)

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    this.isActive = true,
    this.barcode,
    this.category,
    this.createdAt,
    this.updatedAt,
  });

  Product copyWith({
    String? id,
    String? name,
    int? price,
    int? stock,
    bool? isActive,
    String? barcode,
    String? category,
    int? createdAt,
    int? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      stock: stock ?? this.stock,
      isActive: isActive ?? this.isActive,
      barcode: barcode ?? this.barcode,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'stock': stock,
      'isActive': isActive,
      'barcode': barcode,
      'category': category,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    int toInt(dynamic v) {
      if (v == null) return 0;
      if (v is int) return v;
      return int.tryParse(v.toString()) ?? 0;
    }

    bool toBool(dynamic v) {
      if (v == null) return true;
      if (v is bool) return v;
      final s = v.toString().toLowerCase();
      return s == 'true' || s == '1';
    }

    int? toIntNullable(dynamic v) {
      if (v == null) return null;
      if (v is int) return v;
      return int.tryParse(v.toString());
    }

    return Product(
      id: map['id']?.toString() ?? '',
      name: map['name']?.toString() ?? '',
      price: toInt(map['price']),
      stock: toInt(map['stock']),
      isActive: toBool(map['isActive']),
      barcode: map['barcode']?.toString(),
      category: map['category']?.toString(),
      createdAt: toIntNullable(map['createdAt']),
      updatedAt: toIntNullable(map['updatedAt']),
    );
  }
}
