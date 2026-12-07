# SoleMate

Aplikasi layanan pencucian sepatu yang terdiri dari aplikasi Flutter dan REST API Express dengan database MySQL.

## Struktur repository

- `soulmateapp/` — aplikasi Flutter.
- `solemate-api/` — REST API, skema MySQL, dan skrip setup database.

## Persyaratan

- Flutter SDK dan Dart.
- Node.js dan npm.
- Database MySQL.
- Akun Cloudinary untuk unggah gambar.

## Menjalankan API secara lokal

1. Buka terminal di folder `solemate-api/`, lalu instal dependensi:

   ```sh
   npm install
   ```

2. Salin `.env.example` menjadi `.env` (PowerShell: `Copy-Item .env.example .env`), lalu isi konfigurasi database, JWT, dan Cloudinary.
3. Untuk MySQL lokal, buat database sesuai `DB_NAME`. Untuk Aiven, gunakan nama database dari Aiven dan atur `DB_SSL=true`. File `database/ca.pem` akan digunakan secara lokal jika tersedia.
4. Jalankan setup skema pada database yang dikonfigurasi:

   ```sh
   npm run db:setup
   ```

5. Jalankan server development:

   ```sh
   npm run dev
   ```

Secara default API berjalan di port `3000`. `GET /` dapat digunakan sebagai health check. Rute API menggunakan awalan `/api/auth`, `/api/paket`, `/api/pesanan`, dan `/api/dashboard`.

## Deploy API ke Vercel

Atur **Root Directory** project Vercel ke `solemate-api`, lalu isi environment variables yang diperlukan berdasarkan `.env.example`. Untuk koneksi Aiven, atur `DB_SSL=true`. Jika `database/ca.pem` tidak ikut dalam bundle function, isi `DB_SSL_CA` dengan sertifikat CA Aiven lengkap. API tetap memvalidasi sertifikat database.

Setelah deploy, buka domain project dengan akhiran `/` untuk melihat respons health check API.

## Menjalankan aplikasi Flutter

1. Atur `ApiConfig.baseUrl` di `soulmateapp/lib/config/api.config.dart` ke URL API yang berakhiran `/api`. Contoh:

   ```dart
   static const String baseUrl = 'https://domain-vercel-anda.vercel.app/api';
   ```

   Untuk emulator Android lokal gunakan `http://10.0.2.2:3000/api`. Untuk perangkat fisik, gunakan alamat IP LAN komputer development.
2. Buka terminal di `soulmateapp/`, ambil dependensi, lalu jalankan aplikasi:

   ```sh
   flutter pub get
   flutter run
   ```

## Perintah validasi

Build API:

```sh
cd solemate-api
npm run build
```

Analisis Flutter:

```sh
cd soulmateapp
flutter analyze
```

Jangan unggah file `.env` atau kredensial asli ke GitHub. Gunakan `.env.example` sebagai templat konfigurasi.
