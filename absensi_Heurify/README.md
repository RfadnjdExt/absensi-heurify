# Absensi Heurify

Sistem kehadiran dan manajemen ritme kerja berbasis Flutter dan Kotlin yang memadukan kolaborasi tim, fleksibilitas kerja, ketahanan koneksi, serta kesadaran konteks secara manusiawi tanpa pelacakan rute yang invasif.

## Fitur Utama

- **Pre-Login**: Sapaan waktu otomatis, login dengan ID Karyawan/Email dan kata sandi/PIN, biometrik
- **Kehadiran**: Mid-Day Pivot & Context Shift Tagging, Quiet Escalation, Graceful Delay Signal
- **Live Team Hub**: Overlap Window Radar, Rhythm Drift, Quiet Check-In, Fresh Start mode
- **Jadwal**: Smart Shift Swap Marketplace, Overtime & Time-Off Balance Simulator, Cognitive Load Warning
- **Ritme & Pemulihan**: Dynamic Break Timer, Buddy Check-In, Micro-Win Reflection, Off-Clock Boundary Guard, Rhythm Story
- **Koneksi & Daya**: Dead-Zone Smart Profile, Low-Battery & Thermal Saver, Progressive Trust & Grace Queue, Reconcile Timeline

## Teknologi

- **Flutter**: Riverpod / flutter_bloc, freezed, json_serializable, Dio, flutter_animate, Lottie, fl_chart, flutter_secure_storage
- **Kotlin**: MethodChannel, EventChannel, FusedLocationProviderClient, Geofencing API, SensorManager, WorkManager, Coroutines, SQLite/Room, Android Keystore, BatteryManager, PowerManager
- **Backend**: Laravel / API lokal dengan Laragon dan MySQL

## Struktur Proyek

```
lib/
  main.dart              # Titik masuk dengan sapaan waktu otomatis
  core/
    theme/               # Palet warna Biru, Cream, Grey, Gold, Silver, Pink, Silky
    greeting/            # Helper sapaan waktu (GOOD MORNING/AFTERNOON/EVENING/NIGHT)
    network/             # Klien Dio terhubung ke server lokal Laragon
    platform/            # MethodChannel & EventChannel
  features/
    authentication/      # Pre-login & autentikasi
    attendance/          # Kehadiran & Mid-Day Pivot
    live_team_hub/       # Live Team Hub, Overlap Window Radar, Buddy Check-In
    scheduling/          # Penjadwalan & simulator cuti/lembur
    rhythm_story/        # Rhythm Story
    quiet_check_in/      # Quiet Check-In
    off_duty/            # Off-Duty / Boundary Guard
    reconcile_timeline/  # Reconcile Timeline
  models/                # freezed & json_serializable
  providers/             # Manajemen state
android/
  MainActivity.kt        # Jembatan channel komunikasi native
</structure>