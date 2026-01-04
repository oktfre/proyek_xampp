import 'package:flutter/foundation.dart';
import '../models/product_model.dart';
import 'api_client.dart';

class ProductService extends ChangeNotifier {
  final ApiClient _api = ApiClient();

  /// Cache lokal untuk beberapa operasi yang butuh notifyListeners
  List<Product> _cachedProducts = [];
  List<Product> get cachedProducts => _cachedProducts;

  // =================== HELPER PRIVAT ===================

  Future<List<Product>> _fetchAllProducts() async {
    final res = await _api.get('/products');
    final list = (res.data as List).cast<Map<String, dynamic>>();

    final products = list.map((e) => Product.fromMap(e)).toList();

    // Urutkan berdasarkan name (naik) seperti orderBy('name')
    products
        .sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    _cachedProducts = products;
    notifyListeners();

    return products;
  }

  Future<Product?> _fetchProductById(String id) async {
    try {
      final res = await _api.get('/products/$id');
      final data = res.data as Map<String, dynamic>;
      return Product.fromMap(data);
    } catch (_) {
      return null;
    }
  }

  Future<void> _updateRawProductMap(
      String id, Map<String, dynamic> patch) async {
    // Ambil data lama dulu supaya field lain tidak hilang
    final existing = await _fetchProductById(id);
    if (existing == null) {
      throw Exception('Produk tidak ditemukan');
    }

    final newMap = {
      ...existing.toMap(),
      ...patch,
    };

    await _api.put('/products/$id', data: newMap);
    await _fetchAllProducts();
  }

  // =================== CRUD DASAR ===================

  /// ✅ Add product dengan error handling (MockAPI)
  Future<void> addProduct(Product product) async {
    try {
      final data = product.toMap();
      // Biarkan MockAPI generate id
      data.remove('id');
      await _api.post('/products', data: data);
      await _fetchAllProducts();
    } catch (e) {
      throw Exception('Gagal menambah produk: $e');
    }
  }

  /// ✅ Get products aktif (isActive == true), diurutkan nama
  ///   Dikemas sebagai Stream agar tetap kompatibel dengan StreamBuilder
  Stream<List<Product>> getProducts() async* {
    final products = await _fetchAllProducts();

    final active = products.where((p) => p.isActive == true).toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    yield active;
  }

  /// ✅ Low stock products (stock <= 5) – filter di client
  Stream<List<Product>> getLowStockProducts() async* {
    final products = await _fetchAllProducts();

    final result = products
        .where((p) => p.isActive == true && p.stock <= 5)
        .toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    yield result;
  }

  /// ✅ Get product by ID
  Stream<Product?> getProductById(String id) async* {
    final product = await _fetchProductById(id);
    yield product;
  }

  /// ✅ Update product full
  Future<void> updateProduct(Product product) async {
    try {
      await _api.put('/products/${product.id}', data: product.toMap());
      await _fetchAllProducts();
    } catch (e) {
      throw Exception('Gagal update produk: $e');
    }
  }

  /// ✅ Update stock sederhana
  Future<void> updateStock(String productId, int newStock) async {
    try {
      await _updateRawProductMap(productId, {
        'stock': newStock,
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      });
    } catch (e) {
      throw Exception('Gagal update stock: $e');
    }
  }

  /// ✅ Soft delete – set isActive = false
  Future<void> deleteProduct(String productId) async {
    try {
      await _updateRawProductMap(productId, {
        'isActive': false,
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      });
    } catch (e) {
      throw Exception('Gagal menghapus produk: $e');
    }
  }

  // =================== STOCK: DECREASE / INCREASE ===================

  /// ✅ Decrease stock (kasir) – validasi stok
  Future<void> decreaseStock(String productId, int quantity) async {
    try {
      final product = await _fetchProductById(productId);
      if (product == null) {
        throw Exception('Produk tidak ditemukan');
      }

      final currentStock = product.stock;
      final newStock = currentStock - quantity;

      if (newStock < 0) {
        throw Exception('Stock tidak mencukupi. Stock saat ini: $currentStock');
      }

      await _updateRawProductMap(productId, {
        'stock': newStock,
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      });
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal mengurangi stock: $e');
    }
  }

  /// ✅ Increase stock (restock gudang)
  Future<void> increaseStock(String productId, int quantity) async {
    try {
      final product = await _fetchProductById(productId);
      if (product == null) {
        throw Exception('Produk tidak ditemukan');
      }

      final currentStock = product.stock;
      final newStock = currentStock + quantity;

      await _updateRawProductMap(productId, {
        'stock': newStock,
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      });
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Gagal menambah stock: $e');
    }
  }

  // =================== SEARCH & FILTER ===================

  /// ✅ Search products (name / barcode / category) – filter di client
  Stream<List<Product>> searchProducts(String query) async* {
    if (query.isEmpty) {
      yield* getProducts();
      return;
    }

    final lowerQuery = query.toLowerCase();
    final products = await _fetchAllProducts();

    final result = products.where((product) {
      if (product.isActive != true) return false;

      final name = product.name.toLowerCase();
      final barcode = product.barcode?.toLowerCase() ?? '';
      final category = product.category?.toLowerCase() ?? '';

      return name.contains(lowerQuery) ||
          barcode.contains(lowerQuery) ||
          category.contains(lowerQuery);
    }).toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    yield result;
  }

  /// ✅ Search by prefix name – juga filter di client (MockAPI tidak mendukung query seperti Firestore)
  Stream<List<Product>> searchProductsByPrefix(String prefix) async* {
    if (prefix.isEmpty) {
      yield* getProducts();
      return;
    }

    final lowerPrefix = prefix.toLowerCase();
    final products = await _fetchAllProducts();

    final result = products
        .where((p) =>
            p.isActive == true && p.name.toLowerCase().startsWith(lowerPrefix))
        .toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    yield result;
  }

  /// ✅ Get products by category
  Stream<List<Product>> getProductsByCategory(String category) async* {
    final products = await _fetchAllProducts();

    final result = products
        .where((p) =>
            p.isActive == true &&
            (p.category?.toLowerCase() ?? '') == category.toLowerCase())
        .toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    yield result;
  }

  /// ✅ Get all products (termasuk inactive) – untuk admin
  Stream<List<Product>> getAllProducts() async* {
    final products = await _fetchAllProducts();
    yield products;
  }
}
