class AppConstants {
  // App Info
  static const String appName = 'Toko Multi Role';
  static const String appVersion = '1.0.0';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String productsCollection = 'products';
  static const String transactionsCollection = 'transactions';
  static const String categoriesCollection = 'categories';
  
  // Storage Paths
  static const String productImagesPath = 'product_images';
  static const String userAvatarsPath = 'user_avatars';
  
  // Default Values
  static const double defaultTaxRate = 0.11;
  static const int lowStockThreshold = 5;
  static const List<String> productCategories = [
    'Elektronik',
    'Pakaian',
    'Makanan',
    'Minuman',
    'Alat Tulis',
    'Perabotan',
    'Olahraga',
    'Kesehatan',
    'Lainnya'
  ];
  
  // Demo Accounts
  static const Map<String, Map<String, dynamic>> demoAccounts = {
    'admin@toko.com': {
      'password': 'admin123',
      'name': 'Super Administrator',
      'role': 'admin',
    },
    'gudang@toko.com': {
      'password': 'gudang123',
      'name': 'Admin Gudang',
      'role': 'warehouse',
    },
    'kasir@toko.com': {
      'password': 'kasir123',
      'name': 'Kasir Toko',
      'role': 'cashier',
    },
  };
}

class RouteConstants {
  static const String login = '/login';
  static const String admin = '/admin';
  static const String warehouse = '/warehouse';
  static const String cashier = '/cashier';
  static const String pos = '/pos';
  static const String reports = '/reports';
}

class ReportConstants {
  static const List<String> reportTypes = ['Harian', 'Mingguan', 'Bulanan'];
  static const Map<String, String> reportTypeLabels = {
    'daily': 'Harian',
    'weekly': 'Mingguan', 
    'monthly': 'Bulanan',
  };
}