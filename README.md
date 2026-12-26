# Dinda Eyelash

Aplikasi Flutter untuk melihat katalog model eyelash extension dan memesan jadwal perawatan.
Masalah yang diselesaikan: pemesanan lewat chat dan catatan manual mudah tercecer dan berisiko jadwal ganda.

**Nama:** Adinda Dias Salsabila  
**NIM:** 701240088  
**Kelas:** SI 5C

## Fitur
- Registrasi, login, dan logout (Firebase Authentication)
- Beranda dengan kutipan dari REST API (dummyjson.com)
- Katalog dan detail layanan
- Keranjang
- Booking dengan validasi form
- Riwayat booking: lihat dan hapus dengan konfirmasi (Cloud Firestore)
- Profil

## Screenshot
| Login | Beranda | Layanan |
|---|---|---|
| ![Login](screenshots/01_login.png) | ![Beranda](screenshots/02_beranda.png) | ![Layanan](screenshots/03_layanan.png) |

| Keranjang | Booking | Riwayat |
|---|---|---|
| ![Keranjang](screenshots/04_keranjang.png) | ![Booking](screenshots/05_booking.png) | ![Riwayat](screenshots/06_riwayat.png) |

## Teknologi
Flutter 3.x, Dart 3.x, Material 3, provider, firebase_core, firebase_auth, cloud_firestore, http, intl.

## Menjalankan
```bash
flutter pub get
flutter run -d chrome
```
Konfigurasi Firebase ada di `lib/firebase_options.dart`.

## Tautan
- Versi web: https://dindaeyelash-30e00.web.app
- APK: https://github.com/adindadias09/uas-mobile-701240088-dindaeyelash/releases/tag/v1.0.0
- Video: - Video: https://youtu.be/YV2AvsYNDBY

## Sumber aset
Gambar di `assets/images/`: (tulis sumber gambarnya di sini)
