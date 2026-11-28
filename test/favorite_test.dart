import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spotly/data/datasources/dummy_spot_data.dart';
import 'package:spotly/presentation/providers/favorite_providers.dart';

void main() {
  late ProviderContainer container;

  setUp(() => container = ProviderContainer());
  tearDown(() => container.dispose());

  test('toggling a favorite adds then removes it', () {
    final notifier = container.read(favoritesProvider.notifier);
    final id = DummySpotData.spots.first.id;

    expect(container.read(favoriteCountProvider), 0);

    notifier.toggle(id);
    expect(container.read(favoritesProvider).contains(id), isTrue);
    expect(container.read(favoriteCountProvider), 1);
    expect(container.read(favoriteSpotsProvider).single.id, id);

    notifier.toggle(id);
    expect(container.read(favoritesProvider).contains(id), isFalse);
    expect(container.read(favoriteCountProvider), 0);
  });

  test('favoriteSpotsProvider preserves source order', () {
    final notifier = container.read(favoritesProvider.notifier);
    final a = DummySpotData.spots[3].id;
    final b = DummySpotData.spots[1].id;
    notifier.toggle(a);
    notifier.toggle(b);

    final ids = container.read(favoriteSpotsProvider).map((s) => s.id).toList();
    expect(ids, [b, a]);
  });
}
