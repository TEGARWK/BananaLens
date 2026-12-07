# WO-001 — Windows Compatibility & Platform Setup

**Baseline** `main@2b55c50` · **Branch** `feature/ci-cd-windows` · **Tanggal** 7 Desember 2026

**Status saat WO-001 ditutup** PARTIALLY COMPLETED · 9 dari 21 kriteria lulus. **Setelah WO-001-R1** 13/21. **Setelah WO-001-R2** 16/21 (P0 13/15, P1 3/6). Lima pemeriksaan GUI owner berstatus NOT RUN. [Laporan R2](../WO-001-R2/WO-001-R2_REPORT.md)

## Ringkasan

Runner Windows x64 dan adapter desktop telah ditambahkan. Jalur Windows memakai file JPEG/PNG, TFLite Banana Gate, model TFLite dan SVM existing, SQLite FFI, akun lokal, resep lokal, dan chat demo berlabel. Android tetap memakai kamera/galeri, ML Kit, TFLite, SVM, SQLite native, Firebase, Google Sign-In, dan Firestore. SQLite FFI lulus pada host Windows lokal dan runner GitHub. Build lokal terblokir oleh toolchain Visual Studio C++ dan run GitHub gagal saat mengompilasi TensorFlow Lite C. [GitHub Actions run](https://github.com/TEGARWK/BananaLens/actions/runs/47788616557)

## Perubahan implementasi

| Lokasi | Perubahan |
|---|---|
| `.metadata`, `windows/` | Runner resmi Flutter 3.41.9, executable `BananaLens.exe`, ProductName BananaLens, CompanyName TEGARWK, ikon launcher existing, ukuran minimum jendela, dan resolusi path data Flutter relatif terhadap EXE. |
| `lib/core/platform/windows_desktop.dart`, `lib/main.dart`, `lib/providers/` | Seleksi platform terpusat. Windows melewati bootstrap Firebase/dotenv, memakai `LocalAuthService`, `NoOpCloudSyncService`, resep SQLite dan `FakeChatService`. Android mempertahankan konfigurasi semula. |
| `lib/services/camera_access.dart`, scanner dan preprocessing on-device | Pemilih file existing dipakai dengan validasi ekstensi dan isi JPEG/PNG. Windows tidak membuat validator ML Kit. Banana Gate memutuskan penerimaan kategori, lalu pipeline SVM mempertahankan klasifikasi empat kelas, confidence riil dan aturan keamanan pangan existing. |
| `lib/data/sources/app_database.dart`, `lib/providers/scan_notifier.dart` | Factory SQLite FFI Windows menggunakan skema v5 dan repository existing. DB serta salinan foto memakai application support per pengguna, yang dibentuk dari Roaming AppData dan metadata vendor/produk `TEGARWK\BananaLens`. Lokasinya berada di luar ZIP. |
| `lib/ui/`, `lib/core/constants/app_strings.dart`, `lib/core/theme/app_dimens.dart` | Entrypoint Scan Windows berisi pemilih file dan aksi keyboard, login lokal tanpa tombol Google, keterangan cloud, serta chat bertanda demo offline. Tema dan layout Android tetap dipakai. |
| `pubspec.yaml`, `pubspec.lock`, `test/` | Dependency FFI, lockfile selaras dengan Dart 3.11.5, dan tes pada adapter, SQLite, dan UI. |
| `tool/build_windows_tflite.ps1`, `tool/windows_native_smoke.dart`, `tool/package_windows_feasibility.ps1`, `.github/workflows/wo001-windows-feasibility.yml` | Build library dari source terverifikasi, probe native terpisah, validasi startup dan isi bundle, serta workflow manual berizin read-only. |
| `CHANGELOG.md`, `docs/praktikum-ci-cd/WO-001/` | Catatan perubahan dan bukti verifikasi. |

## Dependency dan runtime

- `sqflite_common_ffi` dipin ke **2.4.0+3**, rilis tertinggi yang diperiksa dengan constraint Dart serasi. Rilis 2.4.1 ke atas memerlukan Dart 3.12. Transitive baru adalah `sqlite3` **3.5.2** dan `native_toolchain_c` **0.19.2**. Hook `sqlite3` menyediakan runtime native. Library scan `tflite_flutter 0.12.1` dan versi aplikasi `1.0.0+1` tetap. [SQLite FFI 2.4.0+3](https://pub.dev/packages/sqflite_common_ffi/versions/2.4.0%2B3)
- Lockfile menyesuaikan ke versi dari Flutter 3.41.9 untuk `meta` 1.17.0, `test` 1.30.0, `test_api` 0.7.10 dan `test_core` 0.6.16. Dependency SDK `integration_test` sempat dicoba, lalu dilepas setelah registrant Android release gagal dikompilasi. Probe Windows memakai entry point Dart terpisah.
- Skrip build mematok TensorFlow **v2.20.0**, commit `72fbba3d20f4616d7312b5e2b7f79daf6e82f2fa`. SHA-256 arsip upstream yang diverifikasi adalah `86150D55CE57B2298D8ED42CAA7B91C466AD33D9F7F347117C2257CC576D3413`. Setelah kompilasi berhasil, skrip memeriksa header PE x64, mencatat hash DLL dan menyertakan lisensi Apache 2.0 serta notice dependency. Runner mencari DLL pada `blobs/libtensorflowlite_c-win.dll`, sesuai binding paket terkunci. [Source TensorFlow](https://github.com/tensorflow/tensorflow/tree/72fbba3d20f4616d7312b5e2b7f79daf6e82f2fa/tensorflow/lite/c) · [TFLite Flutter 0.12.1](https://pub.dev/packages/tflite_flutter/versions/0.12.1)
- Paket Windows ditujukan untuk distribusi satu ZIP utuh yang berisi EXE, native DLL, plugin, folder `data`, SQLite, model dan lisensi. Mesin target mungkin memerlukan Visual C++ Redistributable x64. [Panduan Redistributable Microsoft](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist/)
- Kode SQLite upstream berada dalam domain publik. Paket Dart `sqlite3 3.5.2` memakai lisensi MIT. [SQLite copyright](https://www.sqlite.org/copyright.html) · [Paket Dart sqlite3](https://pub.dev/packages/sqlite3/versions/3.5.2)

## Keamanan dan Git

Build Windows memerlukan `.env` nol byte di workspace bersih. Guard diperiksa saat konfigurasi dan sebelum assemble. Installer CMake mengecualikan aset tersebut. Build Android untuk audit regresi memakai fixture nol byte di workspace terisolasi. Keputusan distribusi Gemini lintas platform tetap di WO-002.

Branch aktif `feature/ci-cd-windows` berisi implementasi `8f12765` dan laporan WO-001. Empat laporan WO-000 tetap untracked di workspace. Tidak ada perubahan source Windows di `main`. Perincian hasil dan bukti ada di [WO-001_TEST_RESULTS.md](WO-001_TEST_RESULTS.md).

## Acceptance criteria

| Prioritas | Kriteria | Status dan bukti |
|---|---|---|
| P0 | Windows runner tersedia | PASS · Runner Flutter x64 ada di branch dan runner GitHub tersedia untuk run manual. |
| P0 | Platform adapter terintegrasi | PASS · Tes provider dan widget lulus. UI desktop tidak me-mount provider kamera. |
| P0 | Memilih gambar pada Windows | NOT RUN · Widget dan ketersediaan DLL lulus. Dialog native melalui EXE siap diuji owner. |
| P0 | Inferensi TFLite Windows | PASS · Kedua model asli lulus alokasi, invoke berulang pada isolate, dan disposal dengan DLL x64 Windows di Flutter headless. |
| P0 | Klasifikasi kematangan Windows | PASS · Pipeline Windows menghasilkan `ripe` dengan confidence 99,78% untuk foto Cavendish. Empat fixture historis ditolak Banana Gate. |
| P0 | Non-pisang dan gambar rusak ditangani | PASS · Foto Grace Hopper menghasilkan `uncertain`, JPEG rusak menghasilkan pesan foto tidak bisa dibuka. |
| P0 | SQLite desktop menyimpan dan membaca riwayat | PASS · CRUD native skema v5, buka ulang DB dan path Unicode lulus lokal dan di runner. |
| P0 | Sesi lokal membuka fitur utama | NOT RUN · Layanan sesi dan layar login lulus tes terarah. Login interaktif dari EXE siap diuji owner. |
| P0 | Resep lokal berfungsi | PASS · Repository membaca resep dari DB FFI setelah dibuka ulang. |
| P0 | Chat demo berlabel | PASS · Penyedia demo dan label desktop diverifikasi oleh tes. |
| P0 | Artefak distribusi bebas kredensial privat | PASS · Build bersih, `.env` dikecualikan, dan pemeriksaan nama berkas serta pola kredensial pada isi paket lulus. |
| P0 | Fitur inti Android | PASS · APK release-mode, kamera, galeri, scan dan riwayat lulus. Smoke test memakai akun QA lokal. |
| P0 | Resolusi lockfile, analyzer, automated tests | PASS · Resolusi ketat lulus, analyzer 0 isu, 164/164 tes. |
| P0 | Build release dan startup Windows | PASS · Run R2 kedua membuat EXE produksi. EXE dari direktori ekstraksi terpisah tetap berjalan dan membuat jendela utama. |
| P0 | Seluruh native dependencies tersedia dalam paket | PASS · ZIP memuat engine, plugin, SQLite, TFLite dan lisensi. Manifest hash dan ekstraksi lulus. |
| P1 | Riwayat bertahan setelah restart aplikasi Windows | NOT RUN · Buka ulang database lulus. Pengujian riwayat setelah restart EXE memakai checklist owner. |
| P1 | Layout desktop bebas overflow yang mengganggu | NOT RUN · Widget scan 500×540 serta login/chat 900×720 lulus. Verifikasi jendela dan skala fisik memakai checklist owner. |
| P1 | Navigasi mouse dan keyboard Windows | NOT RUN · Aksi keyboard dan klik widget lulus. Input interaktif EXE memakai checklist owner. |
| P1 | Keterbatasan platform terdokumentasi | PASS · Keterangan tersedia di UI dan laporan. |
| P1 | Identitas dan lokasi data stabil untuk update | PASS · Identitas runner dan path berbasis vendor/produk ditetapkan. Migrasi dua versi adalah lingkup pekerjaan berikutnya. |
| P1 | Perbedaan hasil Android dan Windows | PASS · Cavendish menghasilkan `ripe` dan 99,78% di kedua platform. Penolakan serta batas perbandingan terdokumentasi. |

## Tindak lanjut QC-001

Workflow manual didaftarkan pada `main@9e0c79a` dan dipicu satu kali pada branch fitur di `8f12765`. `main` hanya menerima workflow tersebut. Runner GitHub memakai permission `contents: read`. Run berhenti pada kompilasi TensorFlow Lite dan menghasilkan 0 artefak. [GitHub Actions run](https://github.com/TEGARWK/BananaLens/actions/runs/47788616557)

WO-001-R1 memulihkan TensorFlow Lite C 2.21.0. WO-001-R2 memulihkan build produksi dan menghasilkan ZIP untuk verifikasi GUI owner. [Laporan R1](../WO-001-R1/WO-001-R1_REPORT.md) · [Hasil R2](../WO-001-R2/WO-001-R2_TEST_RESULTS.md)
