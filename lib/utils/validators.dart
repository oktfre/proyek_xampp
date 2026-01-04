class Validators {
  static String? combine(List<String? Function()> validators) {
    for (final validator in validators) {
      final result = validator();
      if (result != null) return result;
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email harus diisi';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password harus diisi';
    }
    if (value.length < 6) {
      return 'Password minimal 6 karakter';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama harus diisi';
    }
    if (value.length < 2) {
      return 'Nama minimal 2 karakter';
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Phone is optional
    }
    if (!RegExp(r'^[0-9+\-\s]+$').hasMatch(value)) {
      return 'Format nomor telepon tidak valid';
    }
    return null;
  }

  static String? validateProductName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama produk harus diisi';
    }
    if (value.length < 2) {
      return 'Nama produk minimal 2 karakter';
    }
    return null;
  }

  static String? validateProductPrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Harga produk harus diisi';
    }
    final price = double.tryParse(value);
    if (price == null) {
      return 'Harga harus berupa angka';
    }
    if (price <= 0) {
      return 'Harga harus lebih dari 0';
    }
    return null;
  }

  static String? validateProductStock(String? value) {
    if (value == null || value.isEmpty) {
      return 'Stok produk harus diisi';
    }
    final stock = int.tryParse(value);
    if (stock == null) {
      return 'Stok harus berupa angka';
    }
    if (stock < 0) {
      return 'Stok tidak boleh negatif';
    }
    return null;
  }

  static String? validateMinStock(String? value) {
    if (value == null || value.isEmpty) {
      return 'Stok minimum harus diisi';
    }
    final minStock = int.tryParse(value);
    if (minStock == null) {
      return 'Stok minimum harus berupa angka';
    }
    if (minStock < 0) {
      return 'Stok minimum tidak boleh negatif';
    }
    return null;
  }

  static String? validateCategory(String? value) {
    if (value == null || value.isEmpty) {
      return 'Kategori harus dipilih';
    }
    return null;
  }

  static String? validatePayment(String? value, double total) {
    if (value == null || value.isEmpty) {
      return 'Jumlah pembayaran harus diisi';
    }
    final payment = double.tryParse(value);
    if (payment == null) {
      return 'Jumlah pembayaran harus berupa angka';
    }
    if (payment < total) {
      return 'Pembayaran kurang dari total';
    }
    return null;
  }
}
