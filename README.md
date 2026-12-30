# Absensi Heurify

Aplikasi absensi karyawan. Terdiri dari aplikasi Flutter (`absensi_Heurify`) dan API Laravel 12 (`absensi_api`).

## Fitur

- **Tim**: jam dan tanggal WIB, Quiet Check-In.
- **Kehadiran**: riwayat absensi berisi nama, ID karyawan, dan lokasi GPS. Form alasan telat saat Clock In lewat 08.10.
- **Request**: tukar shift dan pengajuan cuti dengan upload bukti, lewat persetujuan atasan.
- **Lainnya**: identitas akun, foto profil, status Off Duty (jatah 12 hari), keluar / ganti akun.

## Menjalankan API

```
cd absensi_api
composer install
copy .env.example .env
php artisan key:generate
php artisan migrate --seed
php artisan serve
```

Sesuaikan pengaturan database di `.env` sebelum `migrate`. Akun contoh ada di `database/seeders`.

## Menjalankan aplikasi

```
cd absensi_Heurify
flutter pub get
flutter run
```

Alamat API diatur di `lib/core/network/api_constants.dart` (bawaan `http://127.0.0.1:8000/api`).

- HP Android lewat USB: jalankan `adb reverse tcp:8000 tcp:8000`.
- Emulator Android: pakai `http://10.0.2.2:8000/api`.
