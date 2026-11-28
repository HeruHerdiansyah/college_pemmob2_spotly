import 'package:flutter_test/flutter_test.dart';
import 'package:spotly/core/utils/price_formatter.dart';
import 'package:spotly/data/datasources/dummy_spot_data.dart';
import 'package:spotly/domain/entities/enums.dart';

void main() {
  group('PriceFormatter', () {
    test('formats thousands with dot separators', () {
      expect(PriceFormatter.amount(20000), 'Rp20.000');
      expect(PriceFormatter.amount(5000), 'Rp5.000');
      expect(PriceFormatter.amount(120000), 'Rp120.000');
    });

    test('shows Free for zero-priced spots', () {
      final freeSpot = DummySpotData.spots.firstWhere((s) => s.isFree);
      expect(freeSpot.priceLabel, 'Free');
    });

    test('range uses dash between amounts', () {
      final spot = DummySpotData.spots.firstWhere((s) => !s.isFree);
      expect(spot.priceLabel.contains(' - '), isTrue);
    });
  });

  group('Dataset integrity', () {
    final spots = DummySpotData.spots;

    test('has 10 to 12 records', () {
      expect(spots.length, inInclusiveRange(10, 12));
    });

    test('covers every category', () {
      for (final category in SpotCategory.values) {
        expect(
          spots.any((s) => s.category == category),
          isTrue,
          reason: 'missing category $category',
        );
      }
    });

    test('every facility has a positive and a negative example', () {
      for (final facility in Facility.values) {
        expect(
          spots.any((s) => s.hasFacility(facility)),
          isTrue,
          reason: 'no spot has $facility',
        );
        expect(
          spots.any((s) => !s.hasFacility(facility)),
          isTrue,
          reason: 'every spot has $facility (no negative example)',
        );
      }
    });

    test('hasGroupArea varies', () {
      expect(spots.any((s) => s.hasGroupArea), isTrue);
      expect(spots.any((s) => !s.hasGroupArea), isTrue);
    });

    test('noise levels vary', () {
      for (final noise in NoiseLevel.values) {
        expect(
          spots.any((s) => s.noiseLevel == noise),
          isTrue,
          reason: 'missing noise level $noise',
        );
      }
    });

    test('ids are unique', () {
      expect(spots.map((s) => s.id).toSet().length, spots.length);
    });
  });
}
