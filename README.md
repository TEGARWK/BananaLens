# BananaLens

BananaLens memperkirakan kematangan pisang dari foto menggunakan Computer Vision di perangkat. Aplikasi menyediakan detail hasil, riwayat, rekomendasi resep, dan fitur chat. Rilis stabil terbaru adalah **v1.0.1** (`1.0.1+2`).

| Platform | Kemampuan utama |
|---|---|
| **Android 8.0+** | Kamera dan galeri, inferensi lokal, SQLite, login Firebase dan Google, sinkronisasi metadata Firestore, Gemini Chat dan Recipe dengan fallback. |
| **Windows x64** | Pemilih JPEG/PNG, inferensi lokal, SQLite FFI, akun lokal, resep lokal, dan chat demo berlabel. |

## Unduhan dan instalasi

- [Rilis stabil v1.0.1](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.1) menyediakan APK dan ZIP x64 beserta file SHA-256.
- [Rilis stabil sebelumnya v1.0.0](https://github.com/TEGARWK/BananaLens/releases/tag/v1.0.0) tersedia sebagai baseline update.

Cocokkan hash berkas dengan file checksum resmi. Di Android, instal APK dan izinkan sumber pemasangan tersebut jika diminta. Untuk update, pasang v1.0.1 di atas v1.0.0 tanpa uninstall atau clear data. Di Windows, ekstrak seluruh ZIP ke folder baru dan jalankan `BananaLens.exe` dengan akun Windows yang sama. Sertakan semua DLL dan folder data. Data aplikasi Windows berada di `%APPDATA%\TEGARWK\BananaLens`. [Panduan lengkap](docs/praktikum-ci-cd/WO-008/BANANALENS_VERSION_AND_RELEASE_HISTORY.md)

## Arsitektur dan teknologi

Flutter 3.41.9 dan Dart 3.11.5. Riverpod mengelola state dan memilih layanan menurut platform, GoRouter mengelola navigasi, dan repositori mengakses SQLite serta file. Inferensi memakai ML Kit sebagai precheck pada Android, TFLite dan SVM untuk jalur Computer Vision. Android memakai Firebase AI Logic untuk Gemini dan App Check Play Integrity untuk attestation. [Arsitektur](docs/praktikum-ci-cd/WO-008/BANANALENS_ARCHITECTURE.md) · [AI dan Computer Vision](docs/praktikum-ci-cd/WO-008/BANANALENS_AI_AND_COMPUTER_VISION.md)

## Pengembangan dan pengujian

```bash
git clone https://github.com/TEGARWK/BananaLens.git
cd BananaLens
flutter pub get --enforce-lockfile
flutter analyze --no-pub
flutter test --no-pub
```

Jalankan `flutter run` pada perangkat Android yang terdeteksi. Untuk Windows, siapkan Visual Studio C++ Desktop, gunakan [skrip runtime TFLite](tool/fetch_windows_tflite.ps1), lalu jalankan `flutter run -d windows`. Build Android release membutuhkan konfigurasi signing owner melalui [template lokal](android/key.properties.example) atau secrets workflow. Fitur Gemini memakai konfigurasi Firebase dan App Check.

CI menjalankan quality checks pada push dan pull request ke `main`. Distribusi Android dan Windows dijalankan manual pada ref tepercaya, lalu paket diperiksa sebelum upload. Publikasi GitHub Release dilakukan setelah QC. Bukti terakhir mencatat analyzer **0 masalah**, **171/171 tes** dan **36/36 regresi terarah**. [CI/CD](docs/praktikum-ci-cd/WO-008/BANANALENS_CI_CD_DOCUMENTATION.md) · [Laporan uji](docs/praktikum-ci-cd/WO-008/BANANALENS_FINAL_TEST_REPORT.md)

## Keterbatasan

Windows EXE berstatus Authenticode `NotSigned` dan dapat memunculkan SmartScreen. Gemini membutuhkan internet, layanan Firebase, kuota dan token App Check yang valid. Kualitas foto memengaruhi prediksi. Foto tetap lokal, sedangkan Firestore menyinkronkan metadata. Cakupan OAT mengikuti perangkat yang digunakan owner.

## Dokumentasi akademik dan kredit

Proyek mengintegrasikan Pemrograman Mobile 2, Visi Komputer, dan Kecerdasan Buatan di Politeknik Negeri Indramayu. Jalur A mengerjakan aplikasi Flutter dan integrasi. Jalur B mengerjakan dataset, pelatihan, serta ekspor model Computer Vision. [Indeks praktikum dan bukti](docs/praktikum-ci-cd/README.md) · [Changelog](CHANGELOG.md)

Final QC-008 **PASS WITH NOTES / APPROVED**. Feature Freeze **ACTIVE**. [Status proyek](docs/praktikum-ci-cd/WO-008/BANANALENS_PROJECT_CLOSURE.md)
