import 'package:material_ui/material_ui.dart';

/// Centralized color tokens for the RM Field Portal UI specification.
abstract final class AppColors {
  static const Color primaryBrand = Color(0xFFDB620A);
  static const Color primaryDark = Color(0xFF97291E);
  static const Color secondaryNavy = Color(0xFF053C6D);

  static const Color scaffoldBackground = Color(0xFFF5F7FA);
  static const Color surface = Color(0xFFFFFFFF);

  static const Color textPrimary = Color(0xFF1A1F36);
  static const Color textSecondary = Color(0xFF5E6C84);
  static const Color headerSubtleText = Color(0xFFD0D7DE);

  static const Color success = Color(0xFF1E8E3E);
  static const Color pending = Color(0xFFF9AB00);
  static const Color error = Color(0xFFD93025);

  static const Color divider = Color(0xFFE4E7EB);
  static const Color white = Color(0xFFFFFFFF);

  static Color get secondaryNavyTint => secondaryNavy.withValues(alpha: 0.10);
  static Color get primaryBrandTint => primaryBrand.withValues(alpha: 0.12);
  static Color get primaryDarkTint => primaryDark.withValues(alpha: 0.12);
  static Color get successTint => success.withValues(alpha: 0.12);
  static Color get pendingTint => pending.withValues(alpha: 0.15);
  static Color get neutralTint => textSecondary.withValues(alpha: 0.12);
}
