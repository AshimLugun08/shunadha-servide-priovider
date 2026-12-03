import 'package:flutter/material.dart';

/// ProPartner "Blue & White" palette.
///
/// All colours used across the app must come from here so the brand stays
/// consistent and high-contrast (WCAG AA for text on surfaces).
abstract final class AppColors {
  // ── Brand blues ────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF1E40AF); // Deep Royal Blue
  static const Color primaryAction = Color(0xFF2563EB); // Vibrant Action Blue
  static const Color accent = Color(0xFF38BDF8); // Sky Blue
  static const Color accentLight = Color(0xFF60A5FA); // Light Blue

  // ── Navy / text ────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF0F172A); // Dark Indigo
  static const Color navy = Color(0xFF1E293B); // Accent Navy
  static const Color textSecondary = Color(0xFF475569);
  static const Color textMuted = Color(0xFF94A3B8);
  static const Color textOnPrimary = Colors.white;

  // ── Canvas & surfaces ──────────────────────────────────────────────────
  static const Color background = Color(0xFFF8FAFC); // Cool Off-White
  static const Color surface = Color(0xFFFFFFFF); // Pure White
  static const Color divider = Color(0xFFE2E8F0);
  static const Color inputFill = Color(0xFFF1F5F9);

  /// Subtle blue-tinted card shadow: rgba(37, 99, 235, 0.06)
  static const Color shadow = Color(0x0F2563EB);

  // ── Chips / pills ──────────────────────────────────────────────────────
  static const Color chipBackground = Color(0xFFEFF6FF); // Ice Blue
  static const Color chipBorder = Color(0xFFBFDBFE);

  // ── Status semantics ───────────────────────────────────────────────────
  static const Color success = Color(0xFF10B981); // Emerald – Online
  static const Color successBg = Color(0xFFECFDF5);
  static const Color warning = Color(0xFFF59E0B); // Amber – In Progress
  static const Color warningBg = Color(0xFFFFFBEB);
  static const Color error = Color(0xFFEF4444); // Coral – Urgent
  static const Color errorBg = Color(0xFFFEF2F2);
  static const Color offline = Color(0xFF94A3B8); // Gray – Offline
  static const Color offlineBg = Color(0xFFF1F5F9);

  // ── Gradients ──────────────────────────────────────────────────────────
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryAction, accentLight],
    stops: [0.0, 0.6, 1.0],
  );

  static const List<BoxShadow> cardShadow = [
    BoxShadow(color: shadow, blurRadius: 16, offset: Offset(0, 4)),
  ];
}
