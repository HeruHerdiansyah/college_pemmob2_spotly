import '../../domain/entities/enums.dart';
import '../../domain/entities/spot.dart';

class DummySpotData {
  DummySpotData._();

  static const List<Spot> spots = <Spot>[
    // 1. Featured cafe, quiet, group area, all facilities.
    Spot(
      id: 'sp-01',
      name: 'The Cozy Corner',
      category: SpotCategory.cafe,
      location: 'Dago, Bandung',
      description:
          'A warm corner cafe with soft lighting, deep sofas, and a quiet '
          'upstairs study nook. Great for long reading sessions over a slow '
          'cup of coffee.',
      imageAsset: 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=1200&q=80',
      rating: 4.8,
      reviewCount: 214,
      noiseLevel: NoiseLevel.quiet,
      facilities: {
        Facility.wifi,
        Facility.powerOutlet,
        Facility.ac,
        Facility.parking,
      },
      minPrice: 20000,
      maxPrice: 40000,
      openingHours: '08:00 - 22:00',
      isFeatured: true,
      isPopular: true,
      hasGroupArea: true,
    ),

    // 2. Library, free, quiet, popular. No group area, no power outlet.
    Spot(
      id: 'sp-02',
      name: 'City Central Library',
      category: SpotCategory.library,
      location: 'Bandung',
      description:
          'The main public library with spacious reading rooms, a curated '
          'reference section, and dedicated silent floors for deep focus.',
      imageAsset: 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?w=1200&q=80',
      rating: 4.9,
      reviewCount: 512,
      noiseLevel: NoiseLevel.quiet,
      facilities: {Facility.wifi, Facility.ac, Facility.prayerRoom},
      minPrice: 0,
      maxPrice: 0,
      openingHours: '08:00 - 18:00',
      isFeatured: false,
      isPopular: true,
      hasGroupArea: false,
    ),

    // 3. Coworking space, moderate-lively, group area, all facilities.
    Spot(
      id: 'sp-03',
      name: 'Nimbus Coworking',
      category: SpotCategory.coworking,
      location: 'Sudirman, Jakarta',
      description:
          'A bright coworking hub with hot desks, meeting pods, and reliable '
          'fibre internet. Ideal for remote teams and daily focus sprints.',
      imageAsset: 'https://images.unsplash.com/photo-1497366216548-37526070297c?w=1200&q=80',
      rating: 4.6,
      reviewCount: 178,
      noiseLevel: NoiseLevel.moderate,
      facilities: {
        Facility.wifi,
        Facility.powerOutlet,
        Facility.ac,
        Facility.parking,
        Facility.prayerRoom,
      },
      minPrice: 50000,
      maxPrice: 90000,
      openingHours: '07:00 - 21:00',
      isFeatured: true,
      isPopular: true,
      hasGroupArea: true,
    ),

    // 4. Cafe, moderate noise, no group area, no prayer room/parking.
    Spot(
      id: 'sp-04',
      name: 'Kopi Senja',
      category: SpotCategory.cafe,
      location: 'Setiabudi, Bandung',
      description:
          'A small evening coffee bar with indie playlists, a single long '
          'communal table, and a calm patio out back.',
      imageAsset: 'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=1200&q=80',
      rating: 4.4,
      reviewCount: 96,
      noiseLevel: NoiseLevel.moderate,
      facilities: {Facility.wifi, Facility.powerOutlet},
      minPrice: 15000,
      maxPrice: 30000,
      openingHours: '10:00 - 23:00',
      isFeatured: false,
      isPopular: true,
      hasGroupArea: false,
    ),

    // 5. Library, modest price, quiet, no AC (natural ventilation).
    Spot(
      id: 'sp-05',
      name: 'Dago Reading Room',
      category: SpotCategory.library,
      location: 'Dago, Bandung',
      description:
          'A compact community reading room tucked above a bookstore, with '
          'wooden desks and a gentle breeze from the open windows.',
      imageAsset: 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=1200&q=80',
      rating: 4.7,
      reviewCount: 64,
      noiseLevel: NoiseLevel.quiet,
      facilities: {Facility.wifi, Facility.powerOutlet, Facility.prayerRoom},
      minPrice: 5000,
      maxPrice: 5000,
      openingHours: '09:00 - 17:00',
      isFeatured: false,
      isPopular: false,
      hasGroupArea: true,
    ),

    // 6. Public space, free, lively, no listed facilities, group area.
    Spot(
      id: 'sp-06',
      name: 'Alun-Alun City Park',
      category: SpotCategory.publicSpace,
      location: 'Bandung',
      description:
          'An open city square with shaded benches and a small plaza. Best '
          'for relaxed reading and casual group discussions on sunny days.',
      imageAsset: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=1200&q=80',
      rating: 4.3,
      reviewCount: 240,
      noiseLevel: NoiseLevel.lively,
      facilities: <Facility>{},
      minPrice: 0,
      maxPrice: 0,
      openingHours: 'Open 24 hours',
      isFeatured: false,
      isPopular: true,
      hasGroupArea: true,
    ),

    // 7. Coworking, premium, lively, group area, has all key facilities.
    Spot(
      id: 'sp-07',
      name: 'The Hive Workspace',
      category: SpotCategory.coworking,
      location: 'Kemang, Jakarta',
      description:
          'A premium coworking floor with standing desks, phone booths, and '
          'an energetic lounge. Built for collaborative team days.',
      imageAsset: 'https://images.unsplash.com/photo-1524758631624-e2822e304c36?w=1200&q=80',
      rating: 4.7,
      reviewCount: 203,
      noiseLevel: NoiseLevel.lively,
      facilities: {
        Facility.wifi,
        Facility.powerOutlet,
        Facility.ac,
        Facility.parking,
      },
      minPrice: 60000,
      maxPrice: 120000,
      openingHours: '06:00 - 23:00',
      isFeatured: false,
      isPopular: false,
      hasGroupArea: true,
    ),

    // 8. Cafe, quiet, premium price, no parking, no group area.
    Spot(
      id: 'sp-08',
      name: 'Aroma Library Cafe',
      category: SpotCategory.cafe,
      location: 'Menteng, Jakarta',
      description:
          'A book-lined cafe with plush reading chairs and hushed corners. '
          'A favourite for focused afternoon writing.',
      imageAsset: 'https://images.unsplash.com/photo-1445116572660-236099ec97a0?w=1200&q=80',
      rating: 4.5,
      reviewCount: 132,
      noiseLevel: NoiseLevel.quiet,
      facilities: {Facility.wifi, Facility.powerOutlet, Facility.ac},
      minPrice: 30000,
      maxPrice: 70000,
      openingHours: '09:00 - 22:00',
      isFeatured: false,
      isPopular: false,
      hasGroupArea: false,
    ),

    // 9. Library, free, moderate, no wifi (offline space), has group area.
    Spot(
      id: 'sp-09',
      name: 'Buah Batu Study Hall',
      category: SpotCategory.library,
      location: 'Buah Batu, Bandung',
      description:
          'A quiet study hall with long desks, ample outlets, and a strict '
          'no-phone policy. Perfect for distraction-free revision.',
      imageAsset: 'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?w=1200&q=80',
      rating: 4.6,
      reviewCount: 88,
      noiseLevel: NoiseLevel.moderate,
      facilities: {Facility.powerOutlet, Facility.ac, Facility.prayerRoom},
      minPrice: 0,
      maxPrice: 0,
      openingHours: '08:00 - 20:00',
      isFeatured: false,
      isPopular: false,
      hasGroupArea: true,
    ),

    // 10. Public space, free, moderate, no facilities, no group area.
    Spot(
      id: 'sp-10',
      name: 'City Garden',
      category: SpotCategory.publicSpace,
      location: 'Bandung',
      description:
          'A landscaped garden with quiet walking paths and a handful of '
          'benches. A calm place to read in the open air.',
      imageAsset: 'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=1200&q=80',
      rating: 4.1,
      reviewCount: 57,
      noiseLevel: NoiseLevel.moderate,
      facilities: <Facility>{},
      minPrice: 0,
      maxPrice: 0,
      openingHours: '06:00 - 21:00',
      isFeatured: false,
      isPopular: false,
      hasGroupArea: false,
    ),

    // 11. Cafe, budget, lively, parking but no prayer room, group area.
    Spot(
      id: 'sp-11',
      name: 'Rooftop Brew Co',
      category: SpotCategory.cafe,
      location: 'Braga, Bandung',
      description:
          'A buzzing rooftop cafe with city views, big shared tables, and a '
          'lively weekend crowd. Great for casual group work.',
      imageAsset: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=1200&q=80',
      rating: 4.2,
      reviewCount: 175,
      noiseLevel: NoiseLevel.lively,
      facilities: {Facility.wifi, Facility.powerOutlet, Facility.parking},
      minPrice: 10000,
      maxPrice: 25000,
      openingHours: '11:00 - 24:00',
      isFeatured: true,
      isPopular: false,
      hasGroupArea: true,
    ),

    // 12. Library, quiet, premium, full facilities, no group area.
    Spot(
      id: 'sp-12',
      name: 'Heritage Reading Pavilion',
      category: SpotCategory.library,
      location: 'Kota Tua, Jakarta',
      description:
          'A restored heritage pavilion turned reading room, with tall '
          'windows, warm lamps, and an atmosphere built for long focus.',
      imageAsset: 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=1200&q=80',
      rating: 4.8,
      reviewCount: 141,
      noiseLevel: NoiseLevel.quiet,
      facilities: {
        Facility.wifi,
        Facility.powerOutlet,
        Facility.ac,
        Facility.parking,
        Facility.prayerRoom,
      },
      minPrice: 30000,
      maxPrice: 65000,
      openingHours: '09:00 - 19:00',
      isFeatured: false,
      isPopular: false,
      hasGroupArea: false,
    ),
  ];
}
