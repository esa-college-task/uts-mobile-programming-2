# Jadi ASN (`uts_mobile_programming_2`)

Aplikasi Flutter *micro-learning* sederhana untuk persiapan Seleksi Kompetensi Dasar (SKD) CPNS yang mencakup materi **TWK** (Tes Wawasan Kebangsaan), **TIU** (Tes Intelegensi Umum), dan **TKP** (Tes Karakteristik Pribadi).

## Fitur Utama

- **Header Progres & Streak Mingguan:** Menampilkan sapaan pengguna sesuai waktu, persentase total materi selesai, rincian per kategori (`TWK`, `TIU`, `TKP`), status target harian, dan checklist streak mingguan.
- **Slider Quiz Cepat:** Menampilkan daftar topik yang belum selesai secara horizontal agar mudah diakses langsung.
- **Pencarian & Filter Kategori:** Search bar yang tetap menempel (*pinned*) di bagian atas saat scroll maupun saat mencari, disertai filter `Semua`, `TWK`, `TIU`, `TKP`, dan `Favorit`.
- **Mode List / Grid & Lazy Load:** Pengguna dapat beralih antara tampilan daftar dan grid (otomatis 2-3 kolom pada layar lebar), dengan pemuatan bertahap 6 topik per halaman lewat tombol **Muat Lebih Banyak**.
- **Detail Materi & Latihan Cepat:** Bottom sheet berisi ringkasan poin kunci materi, tombol simpan favorit, serta 1 soal latihan cepat lengkap dengan pembahasan. 

## Package yang Digunakan

- **`flutter_riverpod` (`^3.5.0`)**: Mengelola state aplikasi secara reaktif (daftar modul, filter, pencarian, mode tampilan, lazy load, progres streak, serta data profil pengguna dummy).
- **`google_fonts` (`^9.0.0`)**: Menyediakan tipografi aplikasi menggunakan font `Quicksand` untuk heading/label dan `Lexend` untuk teks isi.
- **`cupertino_icons` (`^1.0.8`)**: Paket ikon bawaan Flutter.
- **`flutter_lints` (`^6.0.0`)** *(dev_dependencies)*: Aturan analisis statis kode Dart/Flutter bersama konfigurasi di [analysis_options.yaml](analysis_options.yaml).

## Struktur Folder `lib/`

```text
lib/
├── core/
│   ├── theme/          # Palet warna, ThemeData, dan skala AppTypography
│   └── widgets/        # Komponen global (loading, empty, error views, toast)
├── features/
│   ├── auth/           # Dummy model user dan auth provider
│   └── home/
│       ├── data/       # Data dummy materi dan implementasi repository
│       ├── domain/     # Model modul, statistik progres, dan kontrak repository
│       └── presentation/
│           ├── pages/      # Halaman utama (HomePage)
│           ├── providers/  # HomeNotifier & HomeState (Riverpod)
│           └── widgets/    # Header, search/filter bar, card list/grid, slider, detail sheet
└── main.dart
```

## Cara Menjalankan

Pastikan Flutter SDK (Dart `^3.13.5`) sudah terpasang, lalu jalankan perintah berikut di folder project:

```bash
flutter pub get
flutter run
```
