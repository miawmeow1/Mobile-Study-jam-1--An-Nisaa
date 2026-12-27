# Mobile-Study-jam-1-An-Nisaa
as MiawMeow

# Profile App — Study Jam #01 Mobile Development
Aplikasi profil peserta sederhana berbasis **Flutter & Dart** yang dibuat dalam rangkaian kegiatan **Study Jam #01: Mobile Development** bersama **Google Developer Groups on Campus (GDGOC) Politeknik Elektronika Negeri Surabaya (PENS)**[cite: 3, 4].

## Fitur & Tampilan
- **Antarmuka Minimalis (Antislop Edition):** Latar gelap netral dengan hierarki tipografi yang tegas dan ruang napas lega.
- **Spotlight Card Interaktif:** Efek sorotan cahaya radial halus yang mengikuti posisi kursor di atas kartu profil (berbasis `MouseRegion` dan `CustomPaint`).
- **Modularisasi Kode:** Data profil (`profil.dart`), fungsi sapaan (`halo.dart`), dan UI utama (`main.dart`) dipisah agar rapi dan mudah dirawat.

## Struktur Proyek
```text
SJ1-MobileDev-GDGOCPENS/
├── latihan_dart/
│   ├── dasar.dart          # Latihan sintaks dasar Dart (variabel, koleksi, loop, fungsi)
│   └── profil.dart         # Latihan class & objek Profil
├── profile_app/
│   ├── lib/
│   │   ├── halo.dart       # Fungsi buatSapaan()
│   │   ├── main.dart       # Entry point & UI Spotlight Card
│   │   └── profil.dart     # Model data & objek profilUtama
│   └── test/
│       └── widget_test.dart # Pengujian tampilan profil
├── screenshots/
│   └── profil-app.png      # Bukti tangkapan layar aplikasi berjalan
├── DESIGN.md               # Panduan desain (palet warna, tipografi, interaksi)
└── README.md
