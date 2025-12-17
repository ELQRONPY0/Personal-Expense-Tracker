import 'package:flutter/material.dart';

class AppConstants {
  // Expense Categories
  static const List<String> categories = [
    'Food',
    'Transport',
    'Rent',
    'Bills',
    'Shopping',
    'Other',
  ];

  // Category Icons
  static final Map<String, IconData> categoryIcons = {
    'Food': Icons.restaurant,
    'Transport': Icons.directions_car,
    'Rent': Icons.home,
    'Bills': Icons.receipt,
    'Shopping': Icons.shopping_bag,
    'Other': Icons.category,
  };

  // Date Filter Options
  static const String filterToday = 'Today';
  static const String filterLast7Days = 'Last 7 Days';
  static const String filterLast30Days = 'Last 30 Days';
  static const String filterCustom = 'Custom Range';
  static const String filterAll = 'All Time';

  // Category Colors (for charts and UI) - Modern gradient colors
  static const Map<String, int> categoryColors = {
    'Food': 0xFF10B981, // Emerald
    'Transport': 0xFF3B82F6, // Blue
    'Rent': 0xFFF59E0B, // Amber
    'Bills': 0xFFEF4444, // Red
    'Shopping': 0xFF8B5CF6, // Purple
    'Other': 0xFF6B7280, // Gray
  };

  // App Colors - Modern gradient palette
  static const int primaryColor = 0xFF6366F1; // Indigo
  static const int primaryDark = 0xFF4F46E5;
  static const int primaryLight = 0xFF818CF8;
  static const int backgroundColor = 0xFFF9FAFB; // Light gray
  static const int cardColor = 0xFFFFFFFF;
  static const int surfaceColor = 0xFFFFFFFF;
  static const int textPrimary = 0xFF111827;
  static const int textSecondary = 0xFF6B7280;
}

