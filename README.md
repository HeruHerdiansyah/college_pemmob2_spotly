# Spotly

Aplikasi mobile berbasis Flutter untuk menemukan tempat fokus kafe, perpustakaan, coworking space, dan ruang publik bagi mahasiswa, freelancer, dan pekerja remote.

## Tech Stack

- **Flutter** + **Dart**
- **Riverpod** ([flutter_riverpod](https://pub.dev/packages/flutter_riverpod)) — state management
- **Google Fonts** ([google_fonts](https://pub.dev/packages/google_fonts)) — tipografi Inter
- [carousel_slider](https://pub.dev/packages/carousel_slider)
- Arsitektur **Clean Architecture ringan**

## Prerequisites

- Flutter SDK (versi stabil terbaru)
- Dart SDK
- Editor (VS Code / Android Studio) atau CLI Flutter

## Konfigurasi, Instalasi & Running

1. Clone atau salin project ke direktori lokal.
2. Buka terminal di direktori `spotly/`.
3. Jalankan perintah berikut untuk mengunduh dependensi:

   ```bash
   flutter pub get
   ```

4. Jalankan aplikasi:

   ```bash
   flutter run
   ```

## Struktur Proyek

Proyek menerapkan **Clean Architecture ringan** (separation of concerns) dengan
pemisahan empat layer:

```
lib/
├── main.dart                # Entry point (ProviderScope + MaterialApp)
│
├── core/                    # Layer: shared (konstanta, tema, util)
│   ├── constants/           # Warna & konstanta layout
│   ├── theme/               # Tema aplikasi
│   └── utils/               # Formatter harga & label enum
│
├── domain/                  # Layer: business logic
│   ├── entities/            # Entity Spot + enum
│   ├── repositories/        # Kontrak SpotRepository (interface)
│   └── usecases/            # get / search / filter spots, price tier
│
├── data/                    # Layer: sumber data & implementasi repository
│   ├── datasources/         # Data dummy spot
│   └── repositories/        # Implementasi SpotRepository
│
└── presentation/            # Layer: UI & state management (Riverpod)
    ├── providers/           # State: spots, filters, favorites, ui
    ├── screens/             # Home, Explore, Favorites, Profile
    └── widgets/             # Komponen UI reusable
```

## Fitur

- Single screen dengan navigasi bawah: Explore, Favorites, dan Profile (tanpa route terpisah).
- Pencarian nama, lokasi, atau kategori secara real-time, lengkap dengan aksi hapus.
- "Find Your Vibe" (mood): Study, Work From Cafe, Group Discussion, dan Quiet Focus.
- Featured spot berupa carousel auto-play, serta carousel "Popular Spots".
- Filter kategori single-select: All, Cafe, Library, Coworking, Public Space.
- Filter lanjutan (bottom sheet): fasilitas, tingkat kebisingan, rating minimum, dan tier harga.
- Sorting: Recommended, Highest Rating, dan Lowest Price.
- Favorit dari semua kartu dan detail sheet, dengan tab Favorites dan empty state.
- Detail spot (modal): gambar, rating, lokasi, deskripsi, harga, jam buka, dan fasilitas.
- Profile dengan jumlah spot tersimpan dan "spots explored" (statistik sesi).

## Notes

- **Gambar online:** foto spot dimuat dari URL Unsplash saat runtime melalui `Image.network`. Koneksi internet diperlukan untuk memuat foto; jika gagal, tampil placeholder netral. Seluruh data dan fitur tetap berjalan offline.
- **Data dummy:** 12 spot fiktif yang mencakup setiap kategori dan fasilitas, dengan contoh positif dan negatif.
