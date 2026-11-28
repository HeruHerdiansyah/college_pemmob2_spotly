import '../entities/enums.dart';
import '../entities/spot.dart';

class PriceTierHelper {
  PriceTierHelper._();

  static const int budgetMax = 30000;
  static const int moderateMax = 60000;

  static PriceTier tierOf(Spot spot) {
    if (spot.maxPrice <= budgetMax) return PriceTier.budget;
    if (spot.maxPrice <= moderateMax) return PriceTier.moderate;
    return PriceTier.premium;
  }

  static bool matches(Spot spot, PriceTier tier) {
    if (tier == PriceTier.any) return true;
    return tierOf(spot) == tier;
  }
}
