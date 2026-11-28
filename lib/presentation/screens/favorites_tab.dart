import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../providers/favorite_providers.dart';
import '../providers/ui_providers.dart';
import '../widgets/empty_state.dart';
import '../widgets/spot_card.dart';
import '../widgets/spot_detail_sheet.dart';

class FavoritesTab extends ConsumerWidget {
  const FavoritesTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteSpotsProvider);
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.pagePadding,
            AppConstants.sectionSpacingSmall,
            AppConstants.pagePadding,
            12,
          ),
          sliver: SliverToBoxAdapter(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Favorite Spots',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontSize: 24,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${favorites.length} saved',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 46,
                  height: 46,
                  decoration: const BoxDecoration(
                    color: AppColors.accentSoft,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite, color: AppColors.accent),
                ),
              ],
            ),
          ),
        ),
        if (favorites.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: EmptyState(
                icon: Icons.favorite_border_rounded,
                title: 'No favorites yet',
                message: 'Tap the heart on any spot to save it here for quick access.',
                actionLabel: 'Explore Spots',
                onAction: () =>
                    ref.read(selectedTabProvider.notifier).select(0),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.pagePadding,
              0,
              AppConstants.pagePadding,
              AppConstants.sectionSpacing,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final spot = favorites[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SpotCard(
                    spot: spot,
                    onTap: () => showSpotDetailSheet(context, ref, spot),
                  ),
                );
              }, childCount: favorites.length),
            ),
          ),
      ],
    );
  }
}
