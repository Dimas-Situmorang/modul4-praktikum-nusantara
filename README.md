# Modul 4 Praktikum - Nusantara Cerdas Mobile

Repositori: https://github.com/Dimas-Situmorang/modul4-praktikum-nusantara

Laporan PDF: [output/pdf/Modul4_Praktikum_707012400086_Dimas_Setiawan_Situmorang.pdf](output/pdf/Modul4_Praktikum_707012400086_Dimas_Setiawan_Situmorang.pdf)

## Fitur

- Formulir tervalidasi dengan Checkbox dan pilihan sesi RadioListTile.
- Riwayat dan status pengajuan dengan state Provider.
- Chat warga-petugas, peta kantor layanan, dan grafik statistik fl_chart.
- NavigationBar dan NavigationRail adaptif.

## Menjalankan aplikasi

```sh
flutter pub get
flutter run -d emulator-5554
```

## Google Maps

Peta kantor memakai `google_maps_flutter` jika API key dimasukkan melalui `lib/config/map_config.dart` dan metadata Android. Tanpa API key, layar menampilkan pratinjau lokal dengan tiga titik kantor layanan.

## Dokumentasi

Tangkapan layar emulator tersedia di [`docs/screenshots/`](docs/screenshots/).

## Identitas

Dimas Setiawan Situmorang - 707012400086  
PPBL - SIKC 48-03 - Telkom University  
Tahun akademik 2026-2027
