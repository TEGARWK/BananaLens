# Rancangan pipeline WO-004

## Workflow existing

Repo memiliki feasibility Windows manual yang memakai `windows-2025-vs2026`, Flutter 3.41.9, lockfile, tes SQLite FFI, verifikasi DLL TFLite yang dipin, probe inferensi, build release, startup dari ZIP, dan upload dengan retensi tujuh hari. `contents: read` dan checkout tanpa penyimpanan kredensial sudah diterapkan. Peringatan `actions/cache` tentang runtime Node.js 20 tercatat pada WO-002A. WO-003 menambahkan probe signing Android sebagai reusable workflow. Belum ada workflow produksi Android.

## Android

1. Gunakan runner standar `ubuntu-24.04`, Java 17, Flutter 3.41.9, checkout SHA yang disetujui dengan `persist-credentials: false`, dan `flutter pub get --enforce-lockfile`. Jalankan analyze dan tes tanpa memasukkan signing secrets pada tahap itu.
2. Pada job distribusi yang dipicu manual untuk ref tepercaya, batasi akses ke `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, dan `ANDROID_KEY_PASSWORD`. Decode ke direktori unik di `RUNNER_TEMP`, gunakan `umask 077`, dan berikan path ke Gradle melalui `ANDROID_KEYSTORE_PATH`. Konfigurasi Gradle sudah mendukung variabel environment dan menolak signing release yang tidak lengkap. Instalasi lokal tetap memakai `android/key.properties` yang diabaikan Git.
3. Bangun `flutter build apk --release --no-pub` tanpa build-time Gemini atau App Check debug key. Gunakan `apksigner verify --print-certs` untuk memvalidasi signature dan fingerprint owner yang dipin. Periksa package, versi, alignment, dan isi arsip. Hapus direktori signing pada sukses, gagal, dan penghentian yang dapat ditangani. Jangan tempatkan direktori itu dalam cache atau artifact.
4. Upload hanya APK dan file SHA-256 yang telah diverifikasi. Gunakan retensi sesingkat kebutuhan praktikum dan cek aturan biaya sebelum dispatch. Gate publikasi pada QC dan OAT release fisik.

`android/app/google-services.json` tersedia di clean checkout dan cocok dengan package `com.fruitlens.fruitlens`. SDK memakai Firebase AI Logic managed proxy dan Play Integrity. Scope build tidak memerlukan Gemini API key privat, App Check debug token, service account, atau perubahan plan Spark.

## Windows

Gunakan workflow feasibility yang sudah lulus sebagai dasar WO-004 agar tahap pengujian tidak terduplikasi. Pertahankan workaround CMake/Firebase Auth MSVC, runtime TFLite yang dipin dan audit DLL. Verifikasi SQLite FFI dan inferensi kedua model. Bangun release tanpa signing credentials Android, paketkan EXE, DLL, folder `data`, runtime, dan lisensi. Uji startup dari hasil ekstraksi, lalu upload ZIP dan checksum setelah manifest cocok. Chat demo dan resep lokal tetap menjadi jalur Windows.

## Identitas artefak dan uji update

- Cabang rilis harus tepercaya. Gunakan `permissions: contents: read` hanya pada job yang checkout dan tanpa izin tulis untuk workflow build. Signing tidak berjalan pada pull request maupun `pull_request_target`.
- Ambil versi dari `pubspec.yaml`, lalu cocokkan dengan metadata APK/EXE. Gunakan nama seperti `BananaLens-1.0.0-android.apk` dan `BananaLens-1.0.0-windows-x64.zip`. Ringkasan menyertakan source SHA, versi, signer APK, checksum, dan hasil tes.
- Rilis pertama mempertahankan `1.0.0+1`. Update direncanakan `1.0.1+2` dengan `com.fruitlens.fruitlens` dan signing key yang sama. Uji memasang APK baru di atas versi sebelumnya tanpa uninstall atau clear data, lalu buka sesi dan riwayat scan beserta foto. Uji pembaruan EXE/ZIP dengan data pengguna Windows yang sudah ada.
- Prasyarat produksi mencakup QC-003, probe kredensial yang berhasil, regresi platform, validasi anggaran, dan persetujuan distribusi. WO-003 tidak membuat tag, GitHub Release, atau pipeline produksi.
