import '../../core/utils/price_formatter.dart';
import '../entities/spot.dart';

class SearchSpots {
  const SearchSpots();

  List<Spot> call(List<Spot> spots, String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return spots;

    return spots.where((spot) {
      final name = spot.name.toLowerCase();
      final location = spot.location.toLowerCase();
      final category = SpotFormatters.category(spot.category).toLowerCase();
      return name.contains(normalized) ||
          location.contains(normalized) ||
          category.contains(normalized);
    }).toList();
  }
}
