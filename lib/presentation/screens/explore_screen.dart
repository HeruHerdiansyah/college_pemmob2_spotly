import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../providers/filter_providers.dart';
import '../providers/spot_providers.dart';
import '../widgets/app_header.dart';
import '../widgets/category_filter.dart';
import '../widgets/empty_state.dart';
import '../widgets/featured_spot_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import '../widgets/info_chip.dart';
import '../widgets/mood_selector.dart';
import '../widgets/popular_spots.dart';
import '../widgets/search_field.dart';
import '../widgets/spot_detail_sheet.dart';
import '../widgets/spot_list.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featured = ref.watch(featuredSpotsProvider);
    final popular = ref.watch(popularSpotsProvider);
    final results = ref.watch(filteredSpotsProvider);
    final hasActiveIntent = ref.watch(filterProvider).hasActiveIntent;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.pagePadding,
            AppConstants.sectionSpacingSmall,
            AppConstants.pagePadding,
            0,
          ),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const AppHeader(),
              const SizedBox(height: 16),
              SearchField(onOpenFilters: () => showFilterBottomSheet(context)),
              const SizedBox(height: AppConstants.sectionSpacing),
              const SectionHeader(
                title: 'Find Your Vibe',
                subtitle: 'Pick how you want to focus today',
              ),
              const MoodSelector(),
              const SizedBox(height: AppConstants.sectionSpacing),
            ]),
          ),
        ),
        SliverVisibility(
          visible: !hasActiveIntent,
          maintainState: true,
          maintainAnimation: true,
          maintainSize: false,
          sliver: SliverAnimatedOpacity(
            opacity: hasActiveIntent ? 0 : 1,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (featured.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppConstants.pagePadding,
                          ),
                          child: SectionHeader(title: 'Featured Spot'),
                        ),
                        FeaturedSpotCarousel(spots: featured),
                        const SizedBox(height: AppConstants.sectionSpacing),
                      ],
                    ),
                  if (popular.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppConstants.pagePadding,
                          ),
                          child: SectionHeader(title: 'Popular Spots'),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.pagePadding,
                          ),
                          child: PopularSpots(
                            spots: popular,
                            onTapSpot: (spot) =>
                                showSpotDetailSheet(context, ref, spot),
                          ),
                        ),
                        const SizedBox(height: AppConstants.sectionSpacing),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.pagePadding,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(
                  title: 'Browse by Category',
                  subtitle: 'Filter the list below',
                ),
                const CategoryFilter(),
                const SizedBox(height: 16),
                if (results.isEmpty)
                  EmptyState(
                    icon: Icons.search_off_rounded,
                    title: 'No spots found',
                    message:
                        'Nothing matches your current search or filters. Try '
                        'broadening your criteria.',
                    actionLabel: 'Clear Filters',
                    onAction: () =>
                        ref.read(filterProvider.notifier).clearFilters(),
                  )
                else
                  SpotList(
                    spots: results,
                    onTapSpot: (spot) =>
                        showSpotDetailSheet(context, ref, spot),
                  ),
                if (hasActiveIntent) const SizedBox(height: 8),
                const SizedBox(height: AppConstants.sectionSpacing),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
