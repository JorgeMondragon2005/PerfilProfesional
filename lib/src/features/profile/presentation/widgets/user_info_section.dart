// lib/src/features/profile/presentation/widgets/user_info_section.dart

import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class UserInfoSection extends StatelessWidget {
  final String name;
  final String handle;
  const UserInfoSection({super.key, required this.name, required this.handle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(name, style: AppTheme.headline1),
        const SizedBox(height: AppTheme.spacingSmall / 2),
        Text(handle, style: AppTheme.caption),
      ],
    );
  }
}