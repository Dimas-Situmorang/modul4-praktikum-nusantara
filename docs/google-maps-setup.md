# Konfigurasi Google Maps Android

Repositori ini tidak menyimpan API key. Android Gradle mengambil nilai `MAPS_API_KEY` dari `android/local.properties` dan mengisinya ke placeholder manifest saat build.

## Langkah aktivasi

1. Buat atau pilih project di [Google Cloud Console](https://console.cloud.google.com/).
2. Aktifkan **Maps SDK for Android** dan siapkan akun billing sesuai persyaratan Google Maps Platform.
3. Buat API key dan batasi penggunaan ke **Maps SDK for Android** serta aplikasi Android.
4. Dapatkan SHA-1 untuk build yang dipakai dengan menjalankan `cd android` lalu `./gradlew signingReport` (di PowerShell: `.\gradlew signingReport`). Daftarkan package `com.example.nusantara_cerdas_mobile_707012400086` dan SHA-1 debug untuk emulator.
5. Tambahkan baris berikut ke `android/local.properties` tanpa menghapus konfigurasi SDK yang sudah ada:

   ```properties
   MAPS_API_KEY=masukkan-key-aktif-di-sini
   ```

6. Dari root proyek, jalankan:

   ```powershell
   flutter run -d emulator-5554 --dart-define=GOOGLE_MAPS_ENABLED=true
   ```

Jika key belum dipasang, jalankan tanpa `--dart-define` agar aplikasi menggunakan pratinjau lokal. `android/local.properties` tidak di-commit. Google Maps tetap memasukkan key ke aplikasi Android saat build, jadi batasi key pada aplikasi dan SDK yang sesuai; jangan gunakan key tanpa pembatasan.

Panduan resmi: [Get an API key for the Maps SDK for Android](https://developers.google.com/maps/documentation/android-sdk/get-api-key).
