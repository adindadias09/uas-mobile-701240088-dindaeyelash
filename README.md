# Dinda Eyelash Mobile — Starter

Starter Flutter responsif untuk prototipe aplikasi pemesanan layanan eyelash.

## Menjalankan di Chrome

1. Pastikan Flutter SDK sudah terpasang dan `flutter doctor` sudah memeriksa Flutter.
2. Buka folder proyek ini di VS Code.
3. Jalankan:

```bash
flutter pub get
flutter run -d chrome
```

## Isi prototipe

- Beranda dan navigasi 5 menu.
- Katalog layanan contoh.
- Form booking dengan validasi.
- Riwayat booking.
- Tambah dan hapus booking demo menggunakan Provider.
- Halaman profil/informasi.

## Catatan penting

Ini adalah **prototipe UI dan alur lokal**, belum terhubung ke Firebase dan belum menyimpan data secara permanen. Data layanan, harga, alamat, jam operasional, dan kontak masih perlu diverifikasi serta disesuaikan dengan informasi resmi Dinda Eyelash.

Tahap berikutnya:
1. Konfirmasi katalog 8 model dan harga resmi.
2. Siapkan Firebase project.
3. Hubungkan Firebase Authentication dan Cloud Firestore.
4. Tambahkan login pelanggan/admin dan aturan keamanan Firestore.
5. Uji fitur dan build APK release.

Jangan memasukkan kredensial atau file rahasia ke repositori publik.
