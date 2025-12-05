import '../models/expense.dart';

class ExpenseService {
  static final ExpenseService _instance = ExpenseService._internal();
  factory ExpenseService() => _instance;
  ExpenseService._internal();

  final List<Expense> _expenses = [];

  // Initialize with some dummy data
  void initializeWithDummyData() {
    if (_expenses.isNotEmpty) return;

    final now = DateTime.now();
    _expenses.addAll([
      Expense(
        id: '1',
        title: 'Petrol bunk',
        amount: 1500.0,
        category: 'Transport',
        date: now.subtract(const Duration(days: 1)),
        latitude: 12.9716,
        longitude: 77.5946,
        address: 'MG Road, Bengaluru',
        isAutoCategorized: true,
      ),
      Expense(
        id: '2',
        title: 'Dinner at KFC',
        amount: 850.0,
        category: 'Food',
        date: now.subtract(const Duration(days: 2)),
        latitude: 12.9716,
        longitude: 77.5946,
        address: 'MG Road, Bengaluru',
        notes: 'Family dinner',
        isAutoCategorized: true,
      ),
      Expense(
        id: '3',
        title: 'Biscuit packet',
        amount: 120.0,
        category: 'Snacks',
        date: now.subtract(const Duration(days: 3)),
        isAutoCategorized: true,
      ),
      Expense(
        id: '4',
        title: 'Shopping at Mall',
        amount: 3200.0,
        category: 'Shopping',
        date: now.subtract(const Duration(days: 4)),
        isAutoCategorized: true,
      ),
      Expense(
        id: '5',
        title: 'Lunch at Restaurant',
        amount: 650.0,
        category: 'Food',
        date: now.subtract(const Duration(days: 5)),
        isAutoCategorized: true,
      ),
      Expense(
        id: '6',
        title: 'Uber ride',
        amount: 250.0,
        category: 'Transport',
        date: now.subtract(const Duration(days: 6)),
        isAutoCategorized: true,
      ),
    ]);
  }

  List<Expense> get expenses => List.unmodifiable(_expenses);

  void addExpense(Expense expense) {
    _expenses.insert(0, expense);
  }

  void updateExpense(Expense expense) {
    final index = _expenses.indexWhere((e) => e.id == expense.id);
    if (index != -1) {
      _expenses[index] = expense;
    }
  }

  void deleteExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
  }

  Expense? getExpenseById(String id) {
    try {
      return _expenses.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  double getTotalThisMonth() {
    final now = DateTime.now();
    return _expenses
        .where((e) =>
            e.date.year == now.year && e.date.month == now.month)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  double getTotalLastMonth() {
    final now = DateTime.now();
    final lastMonth = now.subtract(const Duration(days: 30));
    return _expenses
        .where((e) =>
            e.date.year == lastMonth.year &&
            e.date.month == lastMonth.month)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  Map<String, double> getCategoryTotals() {
    final Map<String, double> totals = {};
    for (var expense in _expenses) {
      totals[expense.category] =
          (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  List<Expense> getExpensesByCategory(String category) {
    if (category == 'All') {
      return List.unmodifiable(_expenses);
    }
    return _expenses
        .where((e) => e.category == category)
        .toList();
  }

  Map<DateTime, double> getDailyExpenses() {
    final Map<DateTime, double> daily = {};
    for (var expense in _expenses) {
      final date = DateTime(
        expense.date.year,
        expense.date.month,
        expense.date.day,
      );
      daily[date] = (daily[date] ?? 0) + expense.amount;
    }
    return daily;
  }

  Map<String, double> getMonthlyExpenses() {
    final Map<String, double> monthly = {};
    for (var expense in _expenses) {
      final key =
          '${expense.date.year}-${expense.date.month.toString().padLeft(2, '0')}';
      monthly[key] = (monthly[key] ?? 0) + expense.amount;
    }
    return monthly;
  }

  void clearData() {
    _expenses.clear();
  }
}

