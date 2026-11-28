import 'package:flutter_test/flutter_test.dart';
import 'package:spotly/data/datasources/dummy_spot_data.dart';
import 'package:spotly/domain/entities/enums.dart';
import 'package:spotly/domain/usecases/filter_spots.dart';
import 'package:spotly/domain/usecases/search_spots.dart';

void main() {
  final spots = DummySpotData.spots;
  const filter = FilterSpots();
  const search = SearchSpots();

  group('SearchSpots', () {
    test('matches location case-insensitively', () {
      final result = search(spots, 'dago');
      expect(result, isNotEmpty);
      expect(
        result.every((s) => s.location.toLowerCase().contains('dago')),
        isTrue,
      );
    });

    test('matches category label', () {
      final result = search(spots, 'library');
      expect(result, isNotEmpty);
      expect(
        result.every(
          (s) =>
              s.category == SpotCategory.library ||
              s.name.toLowerCase().contains('library') ||
              s.location.toLowerCase().contains('library'),
        ),
        isTrue,
      );
    });

    test('empty query returns everything', () {
      expect(search(spots, '   ').length, spots.length);
    });

    test('no match returns empty', () {
      expect(search(spots, 'zzzzz'), isEmpty);
    });
  });

  group('FilterSpots', () {
    test('category filter returns only that category', () {
      final result = filter(
        spots,
        const SpotFilter(category: SpotCategory.cafe),
      );
      expect(result, isNotEmpty);
      expect(result.every((s) => s.category == SpotCategory.cafe), isTrue);
    });

    test('single facility filter', () {
      final result = filter(
        spots,
        const SpotFilter(facilities: {Facility.parking}),
      );
      expect(result, isNotEmpty);
      expect(result.every((s) => s.hasFacility(Facility.parking)), isTrue);
    });

    test('combined facilities use AND semantics', () {
      final result = filter(
        spots,
        const SpotFilter(facilities: {Facility.wifi, Facility.powerOutlet}),
      );
      expect(result, isNotEmpty);
      expect(
        result.every(
          (s) =>
              s.hasFacility(Facility.wifi) &&
              s.hasFacility(Facility.powerOutlet),
        ),
        isTrue,
      );
    });

    test('noise filter', () {
      final result = filter(spots, const SpotFilter(noise: NoiseLevel.quiet));
      expect(result, isNotEmpty);
      expect(result.every((s) => s.noiseLevel == NoiseLevel.quiet), isTrue);
    });

    test('minimum rating filter', () {
      final result = filter(spots, const SpotFilter(minRating: 4.5));
      expect(result, isNotEmpty);
      expect(result.every((s) => s.rating >= 4.5), isTrue);
    });

    test('price tier filter', () {
      final premium = filter(
        spots,
        const SpotFilter(priceTier: PriceTier.premium),
      );
      expect(premium, isNotEmpty);
      expect(premium.every((s) => s.maxPrice > 60000), isTrue);
    });

    test('combined filter with empty result', () {
      final result = filter(
        spots,
        const SpotFilter(
          category: SpotCategory.cafe,
          facilities: {Facility.prayerRoom},
          noise: NoiseLevel.quiet,
          minRating: 4.9,
        ),
      );
      expect(result, isEmpty);
    });

    test('search + category combine with AND', () {
      final result = filter(
        spots,
        const SpotFilter(query: 'bandung', category: SpotCategory.library),
      );
      expect(result, isNotEmpty);
      expect(
        result.every(
          (s) =>
              s.category == SpotCategory.library &&
              s.location.toLowerCase().contains('bandung'),
        ),
        isTrue,
      );
    });
  });

  group('Mood rules', () {
    test('WFC requires Wi-Fi AND Power Outlet', () {
      final result = filter(spots, const SpotFilter(mood: Mood.wfc));
      expect(result, isNotEmpty);
      expect(
        result.every(
          (s) =>
              s.hasFacility(Facility.wifi) &&
              s.hasFacility(Facility.powerOutlet),
        ),
        isTrue,
      );
    });

    test('Group Discussion requires hasGroupArea', () {
      final result = filter(
        spots,
        const SpotFilter(mood: Mood.groupDiscussion),
      );
      expect(result, isNotEmpty);
      expect(result.every((s) => s.hasGroupArea), isTrue);
    });

    test('Quiet Focus requires quiet noise', () {
      final result = filter(spots, const SpotFilter(mood: Mood.quietFocus));
      expect(result, isNotEmpty);
      expect(result.every((s) => s.noiseLevel == NoiseLevel.quiet), isTrue);
    });

    test('Study prefers Library/Cafe with a study facility', () {
      final result = filter(spots, const SpotFilter(mood: Mood.study));
      expect(result, isNotEmpty);
      expect(
        result.every(
          (s) =>
              (s.category == SpotCategory.library ||
                  s.category == SpotCategory.cafe) &&
              (s.hasFacility(Facility.wifi) ||
                  s.hasFacility(Facility.powerOutlet)),
        ),
        isTrue,
      );
    });
  });

  group('Sorting', () {
    test('highest rating sorts descending', () {
      final result = filter(
        spots,
        const SpotFilter(sort: SpotSortOption.highestRating),
      );
      for (var i = 0; i < result.length - 1; i++) {
        expect(result[i].rating >= result[i + 1].rating, isTrue);
      }
    });

    test('lowest price sorts ascending by minPrice', () {
      final result = filter(
        spots,
        const SpotFilter(sort: SpotSortOption.lowestPrice),
      );
      for (var i = 0; i < result.length - 1; i++) {
        expect(result[i].minPrice <= result[i + 1].minPrice, isTrue);
      }
    });
  });
}
