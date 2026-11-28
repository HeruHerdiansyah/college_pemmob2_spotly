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

class SpotCard extends ConsumerWidget {
  const SpotCard({super.key, required this.spot, required this.onTap});

  final Spot spot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(spot.id));
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: AppConstants.listImageSize,
                height: AppConstants.listImageSize,
                child: SpotImage(
                  url: spot.imageAsset,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            spot.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium,
                          ),
                        ),
                        const SizedBox(width: 8),
                        RatingChip(rating: spot.rating),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: AppColors.muted,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            '${spot.categoryLabel} · ${spot.location}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        InfoChip(
                          label: spot.priceLabel,
                          icon: Icons.payments_outlined,
                        ),
                        ...spot.facilityLabels
                            .take(2)
                            .map(
                              (f) => InfoChip(
                                label: f,
                                background: AppColors.softGreen,
                              ),
                            ),
                        if (spot.facilityLabels.length > 2)
                          InfoChip(
                            label: '+${spot.facilityLabels.length - 2}',
                            background: AppColors.chipBackground,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              FavoriteButton(
                isFavorite: isFavorite,
                transparent: true,
                size: 20,
                onPressed: () =>
                    ref.read(favoritesProvider.notifier).toggle(spot.id),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
