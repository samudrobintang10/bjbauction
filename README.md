# LelangKu (demo)

Aplikasi lelang aset berbasis Flutter. Proyek ini berjalan sebagai website
tanpa backend. Semua data (aset, login, register) adalah data palsu.

## Menjalankan

```
flutter pub get
flutter run -d chrome
```

Build untuk hosting statis:

```
flutter build web
```

Hasilnya ada di `build/web`.

## Mode demo

Saklar ada di `lib/services/api_config.dart`:

```dart
static const bool useMock = true;
```

- Pengunjung langsung masuk ke Home sebagai tamu, tanpa login.
- Login menerima email dan password apa saja (email harus mengandung `@`).
  Email yang mengandung kata `admin`, misalnya `admin@test.com`, masuk sebagai admin.
- Aset contoh ada di `lib/utils/dummy_data.dart`.
- Favorit disimpan di browser (shared_preferences).
- Foto aset memakai `assets/images/exampleCard.png`. Ganti file itu dengan
  gambarmu sendiri.

Kalau nanti ada backend, ubah `useMock` ke `false` dan isi `baseUrl`.
Backend harus memakai HTTPS dan mengaktifkan CORS agar bisa diakses dari website.

## Struktur singkat

- `lib/pages` halaman
- `lib/widgets` komponen bersama (kartu aset, tombol, form)
- `lib/utils` warna, data contoh, penyimpanan favorit
- `lib/services` autentikasi dan konfigurasi API
