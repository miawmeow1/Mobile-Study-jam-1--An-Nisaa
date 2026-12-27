# Design System — Profil Peserta (Antislop Edition)

Dokumen ini mendefinisikan panduan visual dan interaksi untuk aplikasi `profil_app`.

## 1. Prinsip Desain (Antislop)
- **Tenang & Fokus:** Satu kartu utama dengan hierarki tipografi yang jelas, tanpa elemen dekoratif berlebihan.
- **Ruang Napas Lega:** Padding internal minimal `32px` dan jarak antar seksi terukur (`8px`, `20px`, `24px`).
- **Kontras Tajam:** Latar gelap netral dengan teks putih-abu berjenjang agar nyaman dibaca.

## 2. Palet Warna
| Peran | Hex | Penggunaan |
| :--- | :--- | :--- |
| Canvas | `#0F1115` | Latar belakang utama layar (`Scaffold`) |
| Surface | `#161922` | Latar belakang kartu profil (`SpotlightCard`) |
| Border | `#262B38` | Garis tepi kartu `1px` |
| Divider | `#232834` | Pemisah antara identitas dan bagian minat |
| Text Primary | `#F9FAFB` | Nama lengkap |
| Text Secondary | `#9CA3AF` | Semester / Program Studi, judul `AppBar` |
| Accent | `#60A5FA` | Teks sapaan dan cahaya *spotlight* (`14%` opacity) |

## 3. Tipografi
- **Judul AppBar:** `12px`, SemiBold, uppercase, letter-spacing `2.0`
- **Sapaan:** `14px`, SemiBold, aksen biru `#60A5FA`
- **Nama Utama:** `26px`, Bold, line-height `1.2`
- **Meta (Semester / Prodi):** `14px`, Regular, abu-abu netral
- **Label Bagian:** `11px`, SemiBold, uppercase, letter-spacing `1.4`
- **Isi Minat:** `15px`, Medium

## 4. Komponen Interaktif: Spotlight Card
- **Mekanisme:** `MouseRegion` menangkap koordinat kursor lokal (`event.localPosition`).
- **Visual:** `CustomPaint` merender `RadialGradient` berpusat di kursor dengan radius `220px` dan opacity `0.14` agar tetap halus dan tidak mengganggu keterbacaan teks.
- **Performa:** Efek hanya dirender ulang saat kursor bergerak di atas kartu (`shouldRepaint` membandingkan posisi sebelumnya).