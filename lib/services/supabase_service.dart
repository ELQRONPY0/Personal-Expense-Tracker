import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/expense_model.dart';

class SupabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // ============================================
  // AUTHENTICATION METHODS
  // ============================================

  /// Sign up with email and password
  Future<AuthResponse> signUp(String email, String password) async {
    return await _client.auth.signUp(
      email: email,
      password: password,
    );
  }

  /// Sign in with email and password
  Future<AuthResponse> signIn(String email, String password) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Sign out current user
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// Get current user
  User? getCurrentUser() {
    return _client.auth.currentUser;
  }

  /// Get current session
  Session? getCurrentSession() {
    return _client.auth.currentSession;
  }

  /// Listen to auth state changes
  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  // ============================================
  // EXPENSE CRUD METHODS
  // ============================================

  /// Fetch all expenses for current user
  Future<List<ExpenseModel>> fetchExpenses() async {
    final response = await _client
        .from('expenses')
        .select()
        .order('expense_date', ascending: false)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => ExpenseModel.fromJson(json))
        .toList();
  }

  /// Fetch expenses filtered by date range
  Future<List<ExpenseModel>> fetchExpensesByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final response = await _client
        .from('expenses')
        .select()
        .gte('expense_date', startDate.toIso8601String().split('T')[0])
        .lte('expense_date', endDate.toIso8601String().split('T')[0])
        .order('expense_date', ascending: false)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => ExpenseModel.fromJson(json))
        .toList();
  }

  /// Fetch expenses filtered by category
  Future<List<ExpenseModel>> fetchExpensesByCategory(String category) async {
    final response = await _client
        .from('expenses')
        .select()
        .eq('category', category)
        .order('expense_date', ascending: false)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => ExpenseModel.fromJson(json))
        .toList();
  }

  /// Fetch expenses filtered by category and date range
  Future<List<ExpenseModel>> fetchExpensesByCategoryAndDateRange(
    String category,
    DateTime startDate,
    DateTime endDate,
  ) async {
    final response = await _client
        .from('expenses')
        .select()
        .eq('category', category)
        .gte('expense_date', startDate.toIso8601String().split('T')[0])
        .lte('expense_date', endDate.toIso8601String().split('T')[0])
        .order('expense_date', ascending: false)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => ExpenseModel.fromJson(json))
        .toList();
  }

  /// Add a new expense
  Future<ExpenseModel> addExpense(ExpenseModel expense) async {
    final user = getCurrentUser();
    if (user == null) throw Exception('User not authenticated');

    final data = expense.toJson();
    data.remove('id'); // Let database generate ID
    data.remove('created_at'); // Let database set timestamp
    data['user_id'] = user.id;

    final response = await _client.from('expenses').insert(data).select().single();

    return ExpenseModel.fromJson(response);
  }

  /// Update an existing expense
  Future<ExpenseModel> updateExpense(ExpenseModel expense) async {
    final data = expense.toJson();
    data.remove('id');
    data.remove('user_id');
    data.remove('created_at');

    final response = await _client
        .from('expenses')
        .update(data)
        .eq('id', expense.id)
        .select()
        .single();

    return ExpenseModel.fromJson(response);
  }

  /// Delete an expense
  Future<void> deleteExpense(String expenseId) async {
    await _client.from('expenses').delete().eq('id', expenseId);
  }

  // ============================================
  // AGGREGATION QUERIES
  // ============================================

  /// Get monthly total expenses for current month
  Future<double> getMonthlyTotal() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);

    final response = await _client
        .from('expenses')
        .select('amount')
        .gte('expense_date', startOfMonth.toIso8601String().split('T')[0])
        .lte('expense_date', endOfMonth.toIso8601String().split('T')[0]);

    double total = 0.0;
    for (var item in response) {
      total += (item['amount'] as num).toDouble();
    }

    return total;
  }

  /// Get monthly total for a specific month
  Future<double> getMonthlyTotalForMonth(int year, int month) async {
    final startOfMonth = DateTime(year, month, 1);
    final endOfMonth = DateTime(year, month + 1, 0);

    final response = await _client
        .from('expenses')
        .select('amount')
        .gte('expense_date', startOfMonth.toIso8601String().split('T')[0])
        .lte('expense_date', endOfMonth.toIso8601String().split('T')[0]);

    double total = 0.0;
    for (var item in response) {
      total += (item['amount'] as num).toDouble();
    }

    return total;
  }

  /// Get category-wise totals for current month
  Future<Map<String, double>> getCategoryTotals() async {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);

    final response = await _client
        .from('expenses')
        .select('category, amount')
        .gte('expense_date', startOfMonth.toIso8601String().split('T')[0])
        .lte('expense_date', endOfMonth.toIso8601String().split('T')[0]);

    final Map<String, double> totals = {};
    for (var item in response) {
      final category = item['category'] as String;
      final amount = (item['amount'] as num).toDouble();
      totals[category] = (totals[category] ?? 0.0) + amount;
    }

    return totals;
  }

  /// Get category-wise totals for a specific month
  Future<Map<String, double>> getCategoryTotalsForMonth(int year, int month) async {
    final startOfMonth = DateTime(year, month, 1);
    final endOfMonth = DateTime(year, month + 1, 0);

    final response = await _client
        .from('expenses')
        .select('category, amount')
        .gte('expense_date', startOfMonth.toIso8601String().split('T')[0])
        .lte('expense_date', endOfMonth.toIso8601String().split('T')[0]);

    final Map<String, double> totals = {};
    for (var item in response) {
      final category = item['category'] as String;
      final amount = (item['amount'] as num).toDouble();
      totals[category] = (totals[category] ?? 0.0) + amount;
    }

    return totals;
  }

  /// Get daily expenses for a specific month
  Future<Map<String, double>> getDailyExpensesForMonth(int year, int month) async {
    final startOfMonth = DateTime(year, month, 1);
    final endOfMonth = DateTime(year, month + 1, 0);

    final response = await _client
        .from('expenses')
        .select('expense_date, amount')
        .gte('expense_date', startOfMonth.toIso8601String().split('T')[0])
        .lte('expense_date', endOfMonth.toIso8601String().split('T')[0]);

    final Map<String, double> dailyTotals = {};
    for (var item in response) {
      final date = item['expense_date'] as String;
      final amount = (item['amount'] as num).toDouble();
      dailyTotals[date] = (dailyTotals[date] ?? 0.0) + amount;
    }

    return dailyTotals;
  }

  // ============================================
  // REALTIME SUBSCRIPTIONS
  // ============================================

  /// Subscribe to expenses changes (for Realtime updates)
  RealtimeChannel subscribeToExpenses({
    required Function(List<ExpenseModel>) onInsert,
    required Function(List<ExpenseModel>) onUpdate,
    required Function(List<ExpenseModel>) onDelete,
  }) {
    return _client
        .channel('expenses_changes')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'expenses',
          callback: (payload) {
            final expense = ExpenseModel.fromJson(payload.newRecord);
            onInsert([expense]);
          },
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'expenses',
          callback: (payload) {
            final expense = ExpenseModel.fromJson(payload.newRecord);
            onUpdate([expense]);
          },
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.delete,
          schema: 'public',
          table: 'expenses',
          callback: (payload) {
            final expense = ExpenseModel.fromJson(payload.oldRecord);
            onDelete([expense]);
          },
        )
        .subscribe();
  }
}

