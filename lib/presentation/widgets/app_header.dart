import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppConstants.greeting, style: theme.textTheme.bodySmall),
              const SizedBox(height: 2),
              Text(AppConstants.appName, style: theme.textTheme.headlineMedium),
            ],
          ),
        ),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary),
          ),
          alignment: Alignment.center,
          child: const Icon(Icons.person_outline, color: AppColors.surface),
        ),
      ],
    );
  }
}
