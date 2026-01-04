import '../models/transaction_model.dart' as Models;
import 'api_client.dart';

class TransactionService {
  final ApiClient _api = ApiClient();

  // =================== HELPER PRIVAT ===================

  Future<List<Models.Transaction>> _fetchAllTransactions() async {
    final res = await _api.get('/transactions/');
    final list = (res.data as List).cast<Map<String, dynamic>>();

    final transactions =
        list.map((e) => Models.Transaction.fromMap(e)).toList();

    // urutkan terbaru dulu
    transactions.sort((a, b) => b.date.compareTo(a.date));
    return transactions;
  }

  DateTime _startOfDay(DateTime dt) => DateTime(dt.year, dt.month, dt.day);
  DateTime _endOfDay(DateTime dt) =>
      DateTime(dt.year, dt.month, dt.day, 23, 59, 59, 999);

  DateTime _startOfWeek(DateTime dt) {
    final start = _startOfDay(dt);
    return start.subtract(Duration(days: start.weekday - 1));
  }

  DateTime _endOfWeek(DateTime dt) {
    final start = _startOfWeek(dt);
    return start
        .add(const Duration(days: 7))
        .subtract(const Duration(milliseconds: 1));
  }

  DateTime _startOfYear(int year) => DateTime(year, 1, 1);
  DateTime _endOfYear(int year) => DateTime(year, 12, 31, 23, 59, 59, 999);

  Future<List<Models.Transaction>> _filterByRange(
      DateTime start, DateTime end) async {
    final all = await _fetchAllTransactions();

    return all
        .where((tx) =>
            (tx.date.isAtSameMomentAs(start) || tx.date.isAfter(start)) &&
            (tx.date.isAtSameMomentAs(end) || tx.date.isBefore(end)))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  double _sumRevenue(List<Models.Transaction> list) {
    double total = 0;
    for (final tx in list) {
      total += tx.total;
    }
    return total;
  }

  // =================== PUBLIC API ===================

  /// CREATE – transaksi baru (rollback error ditangkap)
  Future<void> createTransaction(Models.Transaction transaction) async {
    final data = transaction.toMap();

    // id dibuat backend
    data.remove('id');

    try {
      final res = await _api.post('/transactions/', data: data);

      if (res.statusCode != 201) {
        throw Exception('Transaction failed');
      }
    } catch (e) {
      // tampilkan error dari backend (contoh: Stock not sufficient)
      throw Exception(
        e.toString().replaceAll('Exception: ', ''),
      );
    }
  }

  /// READ – semua transaksi
  Stream<List<Models.Transaction>> getTransactions() async* {
    yield await _fetchAllTransactions();
  }

  /// READ – transaksi hari ini
  Stream<List<Models.Transaction>> getTodayTransactions() async* {
    final start = _startOfDay(DateTime.now());
    final end = _endOfDay(DateTime.now());
    yield await _filterByRange(start, end);
  }

  Stream<double> getTodayRevenue() async* {
    final start = _startOfDay(DateTime.now());
    final end = _endOfDay(DateTime.now());
    yield _sumRevenue(await _filterByRange(start, end));
  }

  Stream<int> getTodayTransactionCount() async* {
    final start = _startOfDay(DateTime.now());
    final end = _endOfDay(DateTime.now());
    yield (await _filterByRange(start, end)).length;
  }

  /// READ – rentang tanggal
  Stream<List<Models.Transaction>> getTransactionsByDateRange(
      DateTime start, DateTime end) async* {
    yield await _filterByRange(start, end);
  }

  // =================== LAPORAN HARIAN / MINGGUAN / TAHUNAN ===================

  /// LAPORAN HARIAN – berdasarkan tanggal tertentu
  Stream<List<Models.Transaction>> getDailyTransactions(DateTime day) async* {
    final start = _startOfDay(day);
    final end = _endOfDay(day);
    final list = await _filterByRange(start, end);
    yield list;
  }

  Stream<double> getDailyRevenue(DateTime day) async* {
    final start = _startOfDay(day);
    final end = _endOfDay(day);
    final list = await _filterByRange(start, end);
    yield _sumRevenue(list);
  }

  Stream<int> getDailyTransactionCount(DateTime day) async* {
    final start = _startOfDay(day);
    final end = _endOfDay(day);
    final list = await _filterByRange(start, end);
    yield list.length;
  }

  /// LAPORAN MINGGUAN – berdasarkan tanggal apapun di minggu tsb
  Stream<List<Models.Transaction>> getWeeklyTransactions(
      DateTime anyDayInWeek) async* {
    final start = _startOfWeek(anyDayInWeek);
    final end = _endOfWeek(anyDayInWeek);
    final list = await _filterByRange(start, end);
    yield list;
  }

  Stream<double> getWeeklyRevenue(DateTime anyDayInWeek) async* {
    final start = _startOfWeek(anyDayInWeek);
    final end = _endOfWeek(anyDayInWeek);
    final list = await _filterByRange(start, end);
    yield _sumRevenue(list);
  }

  Stream<int> getWeeklyTransactionCount(DateTime anyDayInWeek) async* {
    final start = _startOfWeek(anyDayInWeek);
    final end = _endOfWeek(anyDayInWeek);
    final list = await _filterByRange(start, end);
    yield list.length;
  }

  /// LAPORAN TAHUNAN – berdasarkan tahun tertentu
  Stream<List<Models.Transaction>> getYearlyTransactions(int year) async* {
    final start = _startOfYear(year);
    final end = _endOfYear(year);
    final list = await _filterByRange(start, end);
    yield list;
  }

  Stream<double> getYearlyRevenue(int year) async* {
    final start = _startOfYear(year);
    final end = _endOfYear(year);
    final list = await _filterByRange(start, end);
    yield _sumRevenue(list);
  }

  Stream<int> getYearlyTransactionCount(int year) async* {
    final start = _startOfYear(year);
    final end = _endOfYear(year);
    final list = await _filterByRange(start, end);
    yield list.length;
  }
}
