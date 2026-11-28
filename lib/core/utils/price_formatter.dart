import '../../domain/entities/enums.dart';
import '../../domain/entities/spot.dart';
import '../../domain/usecases/filter_spots.dart';

class SpotFormatters {
  SpotFormatters._();

  static String category(SpotCategory category) {
    switch (category) {
      case SpotCategory.cafe:
        return 'Cafe';
      case SpotCategory.library:
        return 'Library';
      case SpotCategory.coworking:
        return 'Coworking';
      case SpotCategory.publicSpace:
        return 'Public Space';
    }
  }

  static String facility(Facility facility) {
    switch (facility) {
      case Facility.wifi:
        return 'Wi-Fi';
      case Facility.powerOutlet:
        return 'Power Outlet';
      case Facility.ac:
        return 'AC';
      case Facility.parking:
        return 'Parking';
      case Facility.prayerRoom:
        return 'Prayer Room';
    }
  }

  static String noise(NoiseLevel noise) {
    switch (noise) {
      case NoiseLevel.quiet:
        return 'Quiet';
      case NoiseLevel.moderate:
        return 'Moderate';
      case NoiseLevel.lively:
        return 'Lively';
    }
  }

  static String priceTier(PriceTier tier) {
    switch (tier) {
      case PriceTier.any:
        return 'Any';
      case PriceTier.budget:
        return 'Budget';
      case PriceTier.moderate:
        return 'Moderate';
      case PriceTier.premium:
        return 'Premium';
    }
  }

  static String mood(Mood mood) {
    switch (mood) {
      case Mood.study:
        return 'Study';
      case Mood.wfc:
        return 'Work From Cafe';
      case Mood.groupDiscussion:
        return 'Group Discussion';
      case Mood.quietFocus:
        return 'Quiet Focus';
    }
  }

  static String sortOption(SpotSortOption option) {
    switch (option) {
      case SpotSortOption.recommended:
        return 'Recommended';
      case SpotSortOption.highestRating:
        return 'Highest Rating';
      case SpotSortOption.lowestPrice:
        return 'Lowest Price';
    }
  }
}

class PriceFormatter {
  PriceFormatter._();

  /// 20000 -> "Rp20.000".
  static String amount(int value) {
    final digits = value.toString();
    final buffer = StringBuffer('Rp');
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write('.');
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  /// Range formatting with "Free" handling.
  static String range(Spot spot) {
    if (spot.isFree) return 'Free';
    if (spot.minPrice == spot.maxPrice) return amount(spot.minPrice);
    return '${amount(spot.minPrice)} - ${amount(spot.maxPrice)}';
  }
}

extension SpotPresentation on Spot {
  String get categoryLabel => SpotFormatters.category(category);
  String get noiseLabel => SpotFormatters.noise(noiseLevel);
  String get priceLabel => PriceFormatter.range(this);
  List<String> get facilityLabels =>
      facilities.map(SpotFormatters.facility).toList();
}
