// lib/src/features/profile/presentation/widgets/stat_item.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const StatItem({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.subtleTextColor, size: 28),
        const SizedBox(height: AppTheme.spacingSmall),
        Text(value, style: AppTheme.statValue),
        const SizedBox(height: AppTheme.spacingSmall / 2),
        Text(label, style: AppTheme.statLabel),
      ],
    );
  }
}