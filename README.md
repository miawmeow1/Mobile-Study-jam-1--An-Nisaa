# profile_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# Profile App — Study Jam #01 Mobile Development

Aplikasi profil peserta sederhana berbasis **Flutter & Dart** yang dikembangkan dalam rangkaian kegiatan **Study Jam #01: Mobile Development** bersama **Google Developer Groups on Campus (GDGOC) Politeknik Elektronika Negeri Surabaya (PENS)**[cite: 3, 4].

## Pratinjau Aplikasi
> Simpan tangkapan layar aplikasi di `../screenshots/profil-app.png`[cite: 32], lalu hapus tanda komentar di bawah jika sudah diunggah ke GitHub.

## Fitur Utama
- **Antarmuka Minimalis (Antislop Edition):** Latar gelap netral dengan hierarki tipografi tegas dan ruang napas lega.
- **Spotlight Card Interaktif:** Efek sorotan cahaya radial halus yang mengikuti posisi kursor di atas kartu profil menggunakan `MouseRegion` dan `CustomPaint`.
- **Struktur Kode Modular:** Pemisahan logika dan tampilan agar mudah dibaca (`halo.dart`, `profil.dart`, dan `main.dart`).
- **Widget Test Terverifikasi:** Pengujian otomatis untuk memastikan data profil utama tampil dengan benar.

## Struktur Folder (`profile_app/lib/`)
```text
lib/
├── halo.dart     # Fungsi pembuat sapaan buatSapaan()
├── main.dart     # Entry point aplikasi & UI Spotlight Card
└── profil.dart   # Model class Profil & data profilUtama
