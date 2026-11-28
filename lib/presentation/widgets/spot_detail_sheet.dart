import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/price_formatter.dart';
import '../../domain/entities/spot.dart';
import '../../domain/usecases/price_tier_helper.dart';
import '../providers/favorite_providers.dart';
import '../providers/ui_providers.dart';
import 'favorite_button.dart';
import 'info_chip.dart';
import 'spot_image.dart';

Future<void> showSpotDetailSheet(
  BuildContext context,
  WidgetRef ref,
  Spot spot,
) {
  ref.read(exploredSpotsProvider.notifier).markExplored(spot.id);
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => SpotDetailSheet(spot: spot),
  );
}

class SpotDetailSheet extends ConsumerWidget {
  const SpotDetailSheet({super.key, required this.spot});

  final Spot spot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isFavorite = ref.watch(isFavoriteProvider(spot.id));

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Column(
          children: [
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: EdgeInsets.zero,
                children: [
                  Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 16 / 10,
                        child: SpotImage(url: spot.imageAsset),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: _CircleButton(
                          icon: Icons.close,
                          tooltip: 'Close',
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: FavoriteButton(
                          isFavorite: isFavorite,
                          background: AppColors.surface,
                          onPressed: () => ref
                              .read(favoritesProvider.notifier)
                              .toggle(spot.id),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppConstants.pagePadding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                spot.name,
                                style: theme.textTheme.headlineMedium?.copyWith(
                                  fontSize: 22,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            RatingChip(rating: spot.rating),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            InfoChip(label: spot.categoryLabel),
                            const SizedBox(width: 8),
                            Text(
                              '${spot.reviewCount} reviews',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 16,
                              color: AppColors.muted,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                spot.location,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          spot.description,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 20),
                        _DetailRow(
                          icon: Icons.payments_outlined,
                          label: 'Price range',
                          value: spot.priceLabel,
                        ),
                        _DetailRow(
                          icon: Icons.schedule,
                          label: 'Opening hours',
                          value: spot.openingHours,
                        ),
                        _DetailRow(
                          icon: Icons.volume_up_outlined,
                          label: 'Noise level',
                          value: spot.noiseLabel,
                        ),
                        _DetailRow(
                          icon: Icons.payments_outlined,
                          label: 'Price tier',
                          value: SpotFormatters.priceTier(
                            PriceTierHelper.tierOf(spot),
                          ),
                        ),
                        _DetailRow(
                          icon: Icons.groups_outlined,
                          label: 'Group area',
                          value: spot.hasGroupArea
                              ? 'Available'
                              : 'Not available',
                        ),
                        const SizedBox(height: 8),
                        Text('Facilities', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 10),
                        if (spot.facilities.isEmpty)
                          Text(
                            'No facilities listed.',
                            style: theme.textTheme.bodySmall,
                          )
                        else
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final facility in spot.facilityLabels)
                                InfoChip(
                                  label: facility,
                                  icon: Icons.check_circle_outline,
                                  background: AppColors.softGreen,
                                ),
                            ],
                          ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.chipBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: theme.textTheme.bodySmall)),
          Text(
            value,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.icon,
    required this.onPressed,
    required this.tooltip,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: const CircleBorder(),
      clipBehavior: Clip.antiAlias,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        icon: Icon(icon, size: 20, color: AppColors.ink),
      ),
    );
  }
}
