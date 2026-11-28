import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../providers/favorite_providers.dart';
import '../providers/ui_providers.dart';

class ProfileTab extends ConsumerWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final saved = ref.watch(favoriteCountProvider);
    final explored = ref.watch(exploredCountProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppConstants.pagePadding,
        AppConstants.sectionSpacingSmall,
        AppConstants.pagePadding,
        AppConstants.sectionSpacing,
      ),
      children: [
        Center(
          child: Column(
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person,
                  size: 44,
                  color: AppColors.surface,
                ),
              ),
              const SizedBox(height: 12),
              Text('Focus Explorer', style: theme.textTheme.titleLarge),
              const SizedBox(height: 2),
              Text('Spotly demo profile', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.sectionSpacing),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.favorite,
                iconColor: AppColors.accent,
                value: '$saved',
                label: 'Saved spots',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.visibility_outlined,
                iconColor: AppColors.primary,
                value: '$explored',
                label: 'Spots explored',
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.sectionSpacingSmall),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.cardPadding),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  color: AppColors.muted,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Spot counts reflect this session. "Spots explored" is a '
                    'demo statistic that grows as you open place details.',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppConstants.sectionSpacingSmall),
        Card(
          child: Column(
            children: [
              _SettingRow(
                icon: Icons.place_outlined,
                label: 'Preferences',
                trailing: 'Focus & quiet spaces',
              ),
              const Divider(height: 1),
              _SettingRow(
                icon: Icons.dark_mode_outlined,
                label: 'Appearance',
                trailing: 'Warm light',
              ),
              const Divider(height: 1),
              _SettingRow(
                icon: Icons.favorite_border,
                label: 'Collections',
                trailing: '${ref.watch(favoriteCountProvider)} saved',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor),
            const SizedBox(height: 12),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(fontSize: 28),
            ),
            const SizedBox(height: 2),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.icon,
    required this.label,
    required this.trailing,
  });

  final IconData icon;
  final String label;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
          Text(trailing, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
