import 'package:intl/intl.dart';
import '../models/transaction_model.dart';

class FormatHelper {
  static String formatCurrency(double amount) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(amount);
  }
  
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }
  
  static String formatDateTime(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }
  
  static String formatTime(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }
  
  static String formatMonthYear(DateTime date) {
    return DateFormat('MMMM yyyy').format(date);
  }
}

class ValidationHelper {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email harus diisi';
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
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
  
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName harus diisi';
    }
    return null;
  }
  
  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Harga harus diisi';
    }
    final price = double.tryParse(value);
    if (price == null) {
      return 'Harga harus angka';
    }
    if (price <= 0) {
      return 'Harga harus lebih dari 0';
    }
    return null;
  }
  
  static String? validateStock(String? value) {
    if (value == null || value.isEmpty) {
      return 'Stock harus diisi';
    }
    final stock = int.tryParse(value);
    if (stock == null) {
      return 'Stock harus angka';
    }
    if (stock < 0) {
      return 'Stock tidak boleh negatif';
    }
    return null;
  }
}

class CalculationHelper {
  static double calculateTotal(List<CartItem> items) {
    return items.fold(0, (sum, item) => sum + item.subtotal);
  }
  
  static double calculateChange(double total, double payment) {
    return payment - total;
  }
  
  static bool isPaymentSufficient(double total, double payment) {
    return payment >= total;
  }
}

class DateHelper {
  static DateTime getStartOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }
  
  static DateTime getEndOfDay(DateTime date) {
    return DateTime(date.year, date.month, date.day, 23, 59, 59);
  }
  
  static DateTime getFirstDayOfWeek(DateTime date) {
    return date.subtract(Duration(days: date.weekday - 1));
  }
  
  static DateTime getLastDayOfWeek(DateTime date) {
    return getFirstDayOfWeek(date).add(Duration(days: 6));
  }
  
  static DateTime getFirstDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month, 1);
  }
  
  static DateTime getLastDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }
}