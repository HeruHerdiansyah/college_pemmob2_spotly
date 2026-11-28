import '../entities/enums.dart';
import '../entities/spot.dart';
import 'price_tier_helper.dart';
import 'search_spots.dart';

enum SpotSortOption { recommended, highestRating, lowestPrice }

class SpotFilter {
  const SpotFilter({
    this.query = '',
    this.category,
    this.facilities = const <Facility>{},
    this.noise,
    this.minRating,
    this.priceTier = PriceTier.any,
    this.mood,
    this.sort = SpotSortOption.recommended,
  });

  final String query;

  final SpotCategory? category;

  final Set<Facility> facilities;

  final NoiseLevel? noise;

  final double? minRating;

  final PriceTier priceTier;

  final Mood? mood;

  final SpotSortOption sort;

  bool get hasActiveConstraints =>
      query.trim().isNotEmpty ||
      category != null ||
      facilities.isNotEmpty ||
      noise != null ||
      minRating != null ||
      priceTier != PriceTier.any ||
      mood != null;

  bool get hasActiveIntent => hasActiveConstraints;

  SpotFilter copyWith({
    String? query,
    SpotCategory? category,
    Set<Facility>? facilities,
    NoiseLevel? noise,
    double? minRating,
    PriceTier? priceTier,
    Mood? mood,
    SpotSortOption? sort,
    bool clearCategory = false,
    bool clearNoise = false,
    bool clearMinRating = false,
    bool clearMood = false,
  }) {
    return SpotFilter(
      query: query ?? this.query,
      category: clearCategory ? null : (category ?? this.category),
      facilities: facilities ?? this.facilities,
      noise: clearNoise ? null : (noise ?? this.noise),
      minRating: clearMinRating ? null : (minRating ?? this.minRating),
      priceTier: priceTier ?? this.priceTier,
      mood: clearMood ? null : (mood ?? this.mood),
      sort: sort ?? this.sort,
    );
  }
}

class FilterSpots {
  const FilterSpots({this._search = const SearchSpots()});

  final SearchSpots _search;

  List<Spot> call(List<Spot> spots, SpotFilter filter) {
    final searched = _search(spots, filter.query);

    final result = searched.where((spot) {
      if (filter.category != null && spot.category != filter.category) {
        return false;
      }

      if (!filter.facilities.every(spot.hasFacility)) return false;

      if (filter.noise != null && spot.noiseLevel != filter.noise) return false;

      if (filter.minRating != null && spot.rating < filter.minRating!) {
        return false;
      }

      if (!PriceTierHelper.matches(spot, filter.priceTier)) return false;

      if (filter.mood != null && !matchesMood(spot, filter.mood!)) return false;

      return true;
    }).toList();

    _sort(result, filter.sort);
    return List<Spot>.unmodifiable(result);
  }

  static bool matchesMood(Spot spot, Mood mood) {
    switch (mood) {
      case Mood.study:
        final categoryOk =
            spot.category == SpotCategory.library ||
            spot.category == SpotCategory.cafe;
        final hasStudyFacility =
            spot.hasFacility(Facility.wifi) ||
            spot.hasFacility(Facility.powerOutlet);
        return categoryOk && hasStudyFacility;
      case Mood.wfc:
        return spot.hasFacility(Facility.wifi) &&
            spot.hasFacility(Facility.powerOutlet);
      case Mood.groupDiscussion:
        return spot.hasGroupArea;
      case Mood.quietFocus:
        return spot.noiseLevel == NoiseLevel.quiet;
    }
  }

  void _sort(List<Spot> spots, SpotSortOption sort) {
    switch (sort) {
      case SpotSortOption.recommended:
        return;
      case SpotSortOption.highestRating:
        spots.sort((a, b) => b.rating.compareTo(a.rating));
      case SpotSortOption.lowestPrice:
        spots.sort((a, b) => a.minPrice.compareTo(b.minPrice));
    }
  }
}
