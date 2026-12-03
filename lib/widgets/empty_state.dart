import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';

/// Friendly illustrated empty / error state.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 132,
                height: 132,
                decoration: const BoxDecoration(color: AppColors.chipBackground, shape: BoxShape.circle),
              ),
              Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.chipBorder, width: 1.5),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Icon(icon, size: 42, color: AppColors.primaryAction),
              ),
              const Positioned(top: 10, right: 14, child: _Sparkle(size: 14, color: AppColors.accent)),
              const Positioned(bottom: 16, left: 10, child: _Sparkle(size: 10, color: AppColors.accentLight)),
            ],
          ),
          const SizedBox(height: 20),
          Text(title, style: t.titleMedium, textAlign: TextAlign.center),
          if (message != null) ...[
            const SizedBox(height: 6),
            Text(message!, style: t.bodyMedium, textAlign: TextAlign.center),
          ],
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 20),
            FilledButton.tonal(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}

class _Sparkle extends StatelessWidget {
  const _Sparkle({required this.size, required this.color});
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Icon(Icons.auto_awesome, size: size, color: color);
}
