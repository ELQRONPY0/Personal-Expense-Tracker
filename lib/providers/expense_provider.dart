import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/expense_model.dart';
import '../services/supabase_service.dart';

class ExpenseProvider with ChangeNotifier {
  final SupabaseService _supabaseService = SupabaseService();
  List<ExpenseModel> _expenses = [];
  bool _isLoading = false;
  String? _errorMessage;
  RealtimeChannel? _realtimeChannel;

  List<ExpenseModel> get expenses => _expenses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ExpenseProvider() {
    // Only setup Realtime if user is authenticated
    final user = _supabaseService.getCurrentUser();
    if (user != null) {
      _setupRealtimeSubscription();
    }
  }

  void _setupRealtimeSubscription() {
    // Unsubscribe from existing channel if any
    _realtimeChannel?.unsubscribe();

    _realtimeChannel = _supabaseService.subscribeToExpenses(
      onInsert: (newExpenses) {
        for (var expense in newExpenses) {
          // Check if expense already exists to avoid duplicates
          if (!_expenses.any((e) => e.id == expense.id)) {
            _expenses.add(expense);
          }
        }
        _sortExpenses();
        notifyListeners();
      },
      onUpdate: (updatedExpenses) {
        for (var updated in updatedExpenses) {
          final index = _expenses.indexWhere((e) => e.id == updated.id);
          if (index != -1) {
            _expenses[index] = updated;
          } else {
            // If not found, add it (might be from another device)
            _expenses.add(updated);
          }
        }
        _sortExpenses();
        notifyListeners();
      },
      onDelete: (deletedExpenses) {
        for (var deleted in deletedExpenses) {
          _expenses.removeWhere((e) => e.id == deleted.id);
        }
        notifyListeners();
      },
    );
  }

  /// Reinitialize Realtime subscription (call after login)
  void reinitializeRealtime() {
    _setupRealtimeSubscription();
  }

  void _sortExpenses() {
    _expenses.sort((a, b) {
      final dateCompare = b.expenseDate.compareTo(a.expenseDate);
      if (dateCompare != 0) return dateCompare;
      return b.createdAt.compareTo(a.createdAt);
    });
  }

  Future<void> fetchExpenses() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _supabaseService.fetchExpenses();
      _sortExpenses();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchExpensesByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _supabaseService.fetchExpensesByDateRange(
        startDate,
        endDate,
      );
      _sortExpenses();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchExpensesByCategory(String category) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _supabaseService.fetchExpensesByCategory(category);
      _sortExpenses();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchExpensesByCategoryAndDateRange(
    String category,
    DateTime startDate,
    DateTime endDate,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _expenses = await _supabaseService.fetchExpensesByCategoryAndDateRange(
        category,
        startDate,
        endDate,
      );
      _sortExpenses();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addExpense(ExpenseModel expense) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final newExpense = await _supabaseService.addExpense(expense);
      // Realtime will handle adding to list, but we add it here for immediate UI update
      // Check for duplicates first
      if (!_expenses.any((e) => e.id == newExpense.id)) {
        _expenses.add(newExpense);
        _sortExpenses();
      }
      _errorMessage = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateExpense(ExpenseModel expense) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updatedExpense = await _supabaseService.updateExpense(expense);
      // Realtime will handle update, but we update here for immediate UI update
      final index = _expenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        _expenses[index] = updatedExpense;
        _sortExpenses();
      }
      _errorMessage = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteExpense(String expenseId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _supabaseService.deleteExpense(expenseId);
      // Realtime will handle deletion, but we remove here for immediate UI update
      _expenses.removeWhere((e) => e.id == expenseId);
      _errorMessage = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<double> getMonthlyTotal() async {
    try {
      return await _supabaseService.getMonthlyTotal();
    } catch (e) {
      return 0.0;
    }
  }

  Future<double> getMonthlyTotalForMonth(int year, int month) async {
    try {
      return await _supabaseService.getMonthlyTotalForMonth(year, month);
    } catch (e) {
      return 0.0;
    }
  }

  Future<Map<String, double>> getCategoryTotals() async {
    try {
      return await _supabaseService.getCategoryTotals();
    } catch (e) {
      return {};
    }
  }

  Future<Map<String, double>> getCategoryTotalsForMonth(
      int year, int month) async {
    try {
      return await _supabaseService.getCategoryTotalsForMonth(year, month);
    } catch (e) {
      return {};
    }
  }

  Future<Map<String, double>> getDailyExpensesForMonth(
      int year, int month) async {
    try {
      return await _supabaseService.getDailyExpensesForMonth(year, month);
    } catch (e) {
      return {};
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void dispose() {
    _realtimeChannel?.unsubscribe();
    super.dispose();
  }
}
