import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/spot.dart';
import 'spot_providers.dart';

class FavoritesController extends StateNotifier<Set<String>> {
  FavoritesController() : super(<String>{});

  bool isFavorite(String id) => state.contains(id);

  void toggle(String id) {
    final next = Set<String>.of(state);
    if (!next.remove(id)) next.add(id);
    state = next;
  }

  void clear() => state = <String>{};
}

final favoritesProvider =
    StateNotifierProvider<FavoritesController, Set<String>>(
      (ref) => FavoritesController(),
    );

final favoriteCountProvider = Provider<int>(
  (ref) => ref.watch(favoritesProvider).length,
);

final isFavoriteProvider = Provider.family<bool, String>(
  (ref, id) => ref.watch(favoritesProvider).contains(id),
);

final favoriteSpotsProvider = Provider<List<Spot>>((ref) {
  final favorites = ref.watch(favoritesProvider);
  final spots = ref.watch(allSpotsProvider);
  return spots.where((s) => favorites.contains(s.id)).toList();
});
