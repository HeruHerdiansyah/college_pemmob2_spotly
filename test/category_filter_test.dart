import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotly/domain/entities/enums.dart';
import 'package:spotly/presentation/providers/filter_providers.dart';
import 'package:spotly/presentation/providers/spot_providers.dart';

void main() {
  test('selecting a category filters the spot list', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final before = container.read(filteredSpotsProvider);
    expect(before.length, greaterThan(3));

    container.read(filterProvider.notifier).selectCategory(SpotCategory.cafe);

    final after = container.read(filteredSpotsProvider);
    expect(after, isNotEmpty);
    expect(after.every((s) => s.category == SpotCategory.cafe), isTrue);
    expect(after.length, lessThan(before.length));

    // Selecting "All" (null) restores everything.
    container.read(filterProvider.notifier).selectCategory(null);
    expect(
      container.read(filteredSpotsProvider).length,
      container.read(allSpotsProvider).length,
    );
  });

  test('selectedCategoryProvider reflects selection', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(selectedCategoryProvider), isNull);

    container
        .read(filterProvider.notifier)
        .selectCategory(SpotCategory.library);
    expect(container.read(selectedCategoryProvider), SpotCategory.library);

    container.read(filterProvider.notifier).selectCategory(null);
    expect(container.read(selectedCategoryProvider), isNull);
  });
}
