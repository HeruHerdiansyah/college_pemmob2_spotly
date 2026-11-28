import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/enums.dart';
import '../../domain/usecases/filter_spots.dart';

class FilterController extends StateNotifier<SpotFilter> {
  FilterController() : super(const SpotFilter());

  void setQuery(String query) => state = state.copyWith(query: query);

  void clearQuery() => state = state.copyWith(query: '');

  void selectCategory(SpotCategory? category) {
    state = category == null
        ? state.copyWith(clearCategory: true)
        : state.copyWith(category: category);
  }

  void toggleFacility(Facility facility) {
    final next = Set<Facility>.of(state.facilities);
    if (!next.remove(facility)) next.add(facility);
    state = state.copyWith(facilities: next);
  }

  void applyAdvanced({
    required Set<Facility> facilities,
    required NoiseLevel? noise,
    required double? minRating,
    required PriceTier priceTier,
  }) {
    state = state.copyWith(
      facilities: facilities,
      noise: noise,
      minRating: minRating,
      priceTier: priceTier,
      clearNoise: noise == null,
      clearMinRating: minRating == null,
    );
  }

  void selectMood(Mood? mood) {
    state = mood == null
        ? state.copyWith(clearMood: true)
        : state.copyWith(mood: mood);
  }

  void setSort(SpotSortOption sort) => state = state.copyWith(sort: sort);

  void resetAll() => state = SpotFilter(sort: state.sort);

  void clearFilters() => resetAll();
}

final filterProvider = StateNotifierProvider<FilterController, SpotFilter>((
  ref,
) {
  return FilterController();
});

final searchQueryProvider = Provider<String>(
  (ref) => ref.watch(filterProvider).query,
);

final selectedCategoryProvider = Provider<SpotCategory?>(
  (ref) => ref.watch(filterProvider).category,
);

final selectedMoodProvider = Provider<Mood?>(
  (ref) => ref.watch(filterProvider).mood,
);

final sortOptionProvider = Provider<SpotSortOption>(
  (ref) => ref.watch(filterProvider).sort,
);

final activeFilterCountProvider = Provider<int>((ref) {
  final filter = ref.watch(filterProvider);
  var count = 0;
  if (filter.facilities.isNotEmpty) count += filter.facilities.length;
  if (filter.noise != null) count++;
  if (filter.minRating != null) count++;
  if (filter.priceTier != PriceTier.any) count++;
  return count;
});
