import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/price_formatter.dart';
import '../../domain/entities/spot.dart';
import '../providers/favorite_providers.dart';
import 'favorite_button.dart';
import 'info_chip.dart';
import 'spot_image.dart';

class PopularSpots extends ConsumerWidget {
  const PopularSpots({super.key, required this.spots, required this.onTapSpot});

  final List<Spot> spots;
  final ValueChanged<Spot> onTapSpot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (spots.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.symmetric(vertical: 2),
        itemCount: spots.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final spot = spots[index];
          return _PopularCard(spot: spot, onTap: () => onTapSpot(spot));
        },
      ),
    );
  }
}

class _PopularCard extends ConsumerWidget {
  const _PopularCard({required this.spot, required this.onTap});

  final Spot spot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(spot.id));
    final theme = Theme.of(context);

    return SizedBox(
      width: AppConstants.popularCardWidth,
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    SpotImage(url: spot.imageAsset),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: FavoriteButton(
                        isFavorite: isFavorite,
                        background: AppColors.surface,
                        size: 18,
                        onPressed: () => ref
                            .read(favoritesProvider.notifier)
                            .toggle(spot.id),
                      ),
                    ),
                    Positioned(
                      left: 8,
                      bottom: 8,
                      child: RatingChip(rating: spot.rating, onDark: true),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      spot.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 2),
                    Text(spot.categoryLabel, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
