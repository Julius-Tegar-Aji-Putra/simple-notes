
import 'package:flutter/material.dart';

/// App Color Palette - Modern & Soft Colors
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryLight = Color(0xFFE0E7FF);
  static const Color primaryDark = Color(0xFF4338CA);

  // Background Colors
  static const Color background = Color(0xFFF8FAFC);
  static const Color cardBackground = Colors.white;
  static const Color surface = Color(0xFFF1F5F9);

  // Text Colors
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textTertiary = Color(0xFF94A3B8);

  // Category Colors - Vibrant & Distinct
  static const Color workColor = Color(0xFF3B82F6); // Blue
  static const Color personalColor = Color(0xFF8B5CF6); // Purple
  static const Color shoppingColor = Color(0xFFEC4899); // Pink
  static const Color healthColor = Color(0xFF10B981); // Green
  static const Color otherColor = Color(0xFF6B7280); // Gray

  // Status Colors
  static const Color successGreen = Color(0xFF22C55E);
  static const Color errorRed = Color(0xFFEF4444);
  static const Color warningOrange = Color(0xFFF97316);

  // UI Element Colors
  static const Color borderColor = Color(0xFFE2E8F0);
  static const Color dividerColor = Color(0xFFCBD5E1);
  static const Color shadowColor = Color(0x1A000000);

  /// Get color by category name
  static Color getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'work':
        return workColor;
      case 'personal':
        return personalColor;
      case 'shopping':
        return shoppingColor;
      case 'health':
        return healthColor;
      default:
        return otherColor;
    }
  }

  /// Get light version of category color
  static Color getCategoryColorLight(String category) {
    return getCategoryColor(category).withOpacity(0.1);
  }
}
