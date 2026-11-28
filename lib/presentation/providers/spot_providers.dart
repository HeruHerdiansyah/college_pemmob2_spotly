import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/spot_repository_impl.dart';
import '../../domain/entities/spot.dart';
import '../../domain/repositories/spot_repository.dart';
import '../../domain/usecases/filter_spots.dart';
import '../../domain/usecases/get_spots.dart';
import 'filter_providers.dart';

final spotRepositoryProvider = Provider<SpotRepository>(
  (ref) => const SpotRepositoryImpl(),
);

final allSpotsProvider = Provider<List<Spot>>(
  (ref) => GetSpots(ref.watch(spotRepositoryProvider))(),
);

final featuredSpotsProvider = Provider<List<Spot>>((ref) {
  final spots = ref.watch(allSpotsProvider);
  final featured = spots.where((s) => s.isFeatured).toList();
  if (featured.isNotEmpty) return featured;
  return spots.isEmpty ? const [] : [spots.first];
});

final popularSpotsProvider = Provider<List<Spot>>(
  (ref) => ref.watch(allSpotsProvider).where((s) => s.isPopular).toList(),
);

final filteredSpotsProvider = Provider<List<Spot>>((ref) {
  final spots = ref.watch(allSpotsProvider);
  final filter = ref.watch(filterProvider);
  return const FilterSpots()(spots, filter);
});
