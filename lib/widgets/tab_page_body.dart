import 'package:flutter/material.dart';

import '../core/theme/app_colors.dart';
import 'empty_state.dart';

/// Scaffold body for a tab module: pull-to-refresh + section header + content.
///
/// Used by every tab screen so refresh, padding and empty handling stay uniform.
class TabPageBody extends StatelessWidget {
  const TabPageBody({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onRefresh,
    required this.children,
  });

  final String title;
  final String subtitle;
  final Future<void> Function() onRefresh;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return RefreshIndicator(
      color: AppColors.primaryAction,
      backgroundColor: AppColors.surface,
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Text(title, style: t.headlineSmall),
          const SizedBox(height: 4),
          Text(subtitle, style: t.bodyMedium),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}

/// Placeholder content for a module that is not implemented yet.
class ModuleComingSoon extends StatelessWidget {
  const ModuleComingSoon({super.key, required this.icon, required this.title, required this.message});

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => EmptyState(icon: icon, title: title, message: message);
}
