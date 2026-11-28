import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/price_formatter.dart';
import '../../domain/entities/spot.dart';
import '../../domain/usecases/price_tier_helper.dart';
import '../providers/favorite_providers.dart';
import 'favorite_button.dart';
import 'info_chip.dart';
import 'spot_detail_sheet.dart';
import 'spot_image.dart';

class FeaturedSpotCarousel extends ConsumerStatefulWidget {
  const FeaturedSpotCarousel({super.key, required this.spots});

  final List<Spot> spots;

  @override
  ConsumerState<FeaturedSpotCarousel> createState() =>
      _FeaturedSpotCarouselState();
}

class _FeaturedSpotCarouselState extends ConsumerState<FeaturedSpotCarousel> {
  final CarouselSliderController _controller = CarouselSliderController();
  int _current = 0;

  Future<void> _openDetail(Spot spot) async {
    _controller.stopAutoPlay();
    await showSpotDetailSheet(context, ref, spot);
    if (mounted) _controller.startAutoPlay();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.spots.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        CarouselSlider(
          carouselController: _controller,
          options: CarouselOptions(
            height: 300,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayCurve: Curves.easeInOut,
            pauseAutoPlayOnTouch: true,
            pauseAutoPlayOnManualNavigate: true,
            viewportFraction: 0.8,
            enlargeCenterPage: true,
            onPageChanged: (index, reason) => setState(() => _current = index),
          ),
          items: [
            for (final spot in widget.spots)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _FeaturedSlide(
                  key: ValueKey(spot.id),
                  spot: spot,
                  onTap: () => _openDetail(spot),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < widget.spots.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _current ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _current ? AppColors.primary : AppColors.border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _FeaturedSlide extends ConsumerWidget {
  const _FeaturedSlide({super.key, required this.spot, required this.onTap});

  final Spot spot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isFavoriteProvider(spot.id));
    final theme = Theme.of(context);

    return Material(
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
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0x66000000)],
                        stops: [0.55, 1],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 10,
                    child: InfoChip(
                      label: 'Featured',
                      icon: Icons.local_fire_department_rounded,
                      background: AppColors.accent,
                      foreground: AppColors.ink,
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: FavoriteButton(
                      isFavorite: isFavorite,
                      background: AppColors.surface,
                      onPressed: () =>
                          ref.read(favoritesProvider.notifier).toggle(spot.id),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 12,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            spot.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: AppColors.surface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        RatingChip(rating: spot.rating, onDark: true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppConstants.cardPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          spot.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      InfoChip(label: spot.categoryLabel),
                      InfoChip(
                        label: spot.priceLabel,
                        icon: Icons.payments_outlined,
                      ),
                      InfoChip(
                        label: SpotFormatters.priceTier(
                          PriceTierHelper.tierOf(spot),
                        ),
                        icon: Icons.sell_outlined,
                      ),
                      InfoChip(
                        label: spot.noiseLabel,
                        icon: Icons.volume_up_outlined,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
