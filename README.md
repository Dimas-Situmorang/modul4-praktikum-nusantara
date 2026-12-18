# Modul 4 Praktikum - Nusantara Cerdas Mobile

Aplikasi Flutter untuk soal praktikum Modul 4 PPBL.

## Fitur

- Form tervalidasi dengan Checkbox, RadioListTile, dan status pengiriman.
- Provider, riwayat, chat, peta, grafik fl_chart, dan navigasi adaptif.

## Menjalankan

flutter pub get
flutter run -d emulator-5554

## Mengaktifkan Google Maps Android

Peta menggunakan Google Maps asli saat key tersedia. Untuk mengaktifkannya:

1. Buat project Google Cloud, aktifkan Maps SDK for Android, dan siapkan billing sesuai kebijakan Google.
2. Buat API key yang dibatasi untuk aplikasi Android ini (`com.example.nusantara_cerdas_mobile_707012400086`) dan SHA-1 sertifikat debug/release yang dipakai.
3. Tambahkan `MAPS_API_KEY=key-kamu` ke `android/local.properties`. File ini diabaikan Git dan tidak boleh dimasukkan ke repo.
4. Jalankan `flutter run -d emulator-5554 --dart-define=GOOGLE_MAPS_ENABLED=true`.

Tanpa langkah tersebut, aplikasi menampilkan pratinjau lokal tiga lokasi kantor. Key tidak disertakan pada repo maupun APK laporan.

## Pengumpulan

[Laporan PDF Modul 4 (praktikum + tugas akhir)](https://github.com/Dimas-Situmorang/modul4-praktikum-nusantara/blob/main/output/pdf/Modul4_707012400086_Dimas_Setiawan_Situmorang.pdf)

Repo Soal Tugas Akhir IKAPI Jabar: https://github.com/Dimas-Situmorang/modul4-tubes-ikapi-jabar
