import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

enum PillTone { primary, success, warning, error, neutral }

/// Rounded status/badge pill used for job states, KYC, urgency, etc.
class StatusPill extends StatelessWidget {
  const StatusPill({super.key, required this.label, this.tone = PillTone.primary, this.icon, this.dense = false});

  final String label;
  final PillTone tone;
  final IconData? icon;
  final bool dense;

  (Color fg, Color bg, Color border) get _colors => switch (tone) {
        PillTone.primary => (AppColors.primary, AppColors.chipBackground, AppColors.chipBorder),
        PillTone.success => (const Color(0xFF047857), AppColors.successBg, const Color(0xFFA7F3D0)),
        PillTone.warning => (const Color(0xFFB45309), AppColors.warningBg, const Color(0xFFFDE68A)),
        PillTone.error => (const Color(0xFFB91C1C), AppColors.errorBg, const Color(0xFFFECACA)),
        PillTone.neutral => (AppColors.textSecondary, AppColors.offlineBg, AppColors.divider),
      };

  @override
  Widget build(BuildContext context) {
    final (fg, bg, border) = _colors;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: dense ? 8 : 10, vertical: dense ? 3 : 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: dense ? 12 : 14, color: fg), const SizedBox(width: 4)],
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: dense ? 11 : 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }
}
