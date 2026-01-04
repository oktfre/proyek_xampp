class SalesReport {
  final String period;
  final DateTime startDate;
  final DateTime endDate;
  final double totalRevenue;
  final int totalTransactions;
  final int totalProductsSold;
  final List<DailySales> dailySales;
  final List<ProductSales> topProducts;
  final List<CategorySales> categorySales;

  SalesReport({
    required this.period,
    required this.startDate,
    required this.endDate,
    required this.totalRevenue,
    required this.totalTransactions,
    required this.totalProductsSold,
    required this.dailySales,
    required this.topProducts,
    required this.categorySales,
  });

  Map<String, dynamic> toMap() {
    return {
      'period': period,
      'startDate': startDate.millisecondsSinceEpoch,
      'endDate': endDate.millisecondsSinceEpoch,
      'totalRevenue': totalRevenue,
      'totalTransactions': totalTransactions,
      'totalProductsSold': totalProductsSold,
      'dailySales': dailySales.map((e) => e.toMap()).toList(),
      'topProducts': topProducts.map((e) => e.toMap()).toList(),
      'categorySales': categorySales.map((e) => e.toMap()).toList(),
    };
  }

  factory SalesReport.fromMap(Map<String, dynamic> map) {
    return SalesReport(
      period: map['period'],
      startDate: DateTime.fromMillisecondsSinceEpoch(map['startDate']),
      endDate: DateTime.fromMillisecondsSinceEpoch(map['endDate']),
      totalRevenue: map['totalRevenue'].toDouble(),
      totalTransactions: map['totalTransactions'],
      totalProductsSold: map['totalProductsSold'],
      dailySales: List<DailySales>.from(
          map['dailySales'].map((x) => DailySales.fromMap(x))),
      topProducts: List<ProductSales>.from(
          map['topProducts'].map((x) => ProductSales.fromMap(x))),
      categorySales: List<CategorySales>.from(
          map['categorySales'].map((x) => CategorySales.fromMap(x))),
    );
  }
}

class DailySales {
  final DateTime date;
  final double revenue;
  final int transactions;

  DailySales({
    required this.date,
    required this.revenue,
    required this.transactions,
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date.millisecondsSinceEpoch,
      'revenue': revenue,
      'transactions': transactions,
    };
  }

  factory DailySales.fromMap(Map<String, dynamic> map) {
    return DailySales(
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      revenue: map['revenue'].toDouble(),
      transactions: map['transactions'],
    );
  }
}

class ProductSales {
  final String productId;
  final String productName;
  final int quantitySold;
  final double totalRevenue;

  ProductSales({
    required this.productId,
    required this.productName,
    required this.quantitySold,
    required this.totalRevenue,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'quantitySold': quantitySold,
      'totalRevenue': totalRevenue,
    };
  }

  factory ProductSales.fromMap(Map<String, dynamic> map) {
    return ProductSales(
      productId: map['productId'],
      productName: map['productName'],
      quantitySold: map['quantitySold'],
      totalRevenue: map['totalRevenue'].toDouble(),
    );
  }
}

class CategorySales {
  final String category;
  final double revenue;
  final int itemsSold;

  CategorySales({
    required this.category,
    required this.revenue,
    required this.itemsSold,
  });

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'revenue': revenue,
      'itemsSold': itemsSold,
    };
  }

  factory CategorySales.fromMap(Map<String, dynamic> map) {
    return CategorySales(
      category: map['category'],
      revenue: map['revenue'].toDouble(),
      itemsSold: map['itemsSold'],
    );
  }
}