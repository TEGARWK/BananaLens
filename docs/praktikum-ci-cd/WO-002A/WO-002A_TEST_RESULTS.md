# WO-002A — Hasil pengujian

## Final QC-002A — Owner Test

Project Owner melaporkan **PASS** untuk registrasi App Check dan Play Integrity pada APK release, Gemini Chat dan Recipe asli, fallback saat offline, Google Sign-In, serta riwayat. Baseline yang disetujui juga mencatat Firebase Authentication, Firestore, dan Computer Vision lulus. Final QC-002A **PASS, APPROVED (22/22)** dan Feature Freeze **ACTIVE**. Tabel di bawah mempertahankan hasil yang dijalankan Codex sebelum laporan pengujian owner.

## Baseline dan tes terarah

- Final QC-002 Android dari owner **13 PASS, 1 FAIL (Google Sign-In), 0 NOT RUN**. Riwayat pemindaian **PASS**.
- `flutter pub get --enforce-lockfile` PASS. 31 tes terarah PASS, termasuk adapter Android, fallback Windows, chat kosong/offline/timeout/kuota/App Check, validasi resep, larangan rekomendasi untuk pisang busuk, riwayat SQLite, dan UI riwayat.
- `flutter analyze --no-pub` **0 issues**. `flutter test --no-pub --reporter expanded --concurrency=2` **170/170 PASS**, dari baseline 165. Kedua perintah memakai lockfile kandidat.
- Test doubles membuktikan pemilihan provider dan perilaku fallback. Keberhasilan respons asli dan attestation harus diverifikasi di APK release dengan konfigurasi Firebase dan perangkat QA yang sesuai.

## Android release

| Pemeriksaan | Status | Bukti |
|---|---|---|
| Build APK release, signature, ID dan versi | PASS | Gradle 151 detik. Owner signer, `com.fruitlens.fruitlens`, `1.0.0+1`, signature v2 dan alignment. [Verifikasi APK](evidence/release-apk-verification.json) |
| Instalasi APK dan startup | PASS | Emulator QA API 37, image Google APIs tanpa Play Store. Layar login tampil. [Screenshot](evidence/signed-login.png) |
| Google Sign-In | FAIL di emulator, OAT kandidat BLOCKED | Tombol tersedia. Pesan gagal umum tampil sebelum pemilih akun. Tidak ada akun Google yang dipilih. [Bukti emulator](evidence/android-qa.json) |
| Firebase runtime dan App Check | BLOCKED | Startup berhasil, log inisialisasi Firebase tidak teramati. Status konfigurasi Firebase dan token Play Integrity di perangkat fisik belum terverifikasi. |
| Gemini Chat asli | BLOCKED | Memerlukan App Check valid dan sesi QA. Response parsing, konteks, dan kegagalan teruji. |
| Gemini Recipe asli | BLOCKED | Memerlukan App Check valid dan sesi QA. JSON terstruktur, respons invalid, resep lokal dan guard pisang busuk teruji. |
| Fallback saat offline | PASS otomatis | Kegagalan jaringan chat tertangani dan resep lokal tersedia saat AI gagal. Uji offline fisik masih menunggu sesi QA. |
| Riwayat setelah restart | PASS Final QC-002 dan tes regresi | Owner mengonfirmasi persistensi Android. Tes kandidat mencakup repositori SQLite dan UI riwayat. |
| Login email/password, kamera, galeri, inferensi dan sinkronisasi pada APK kandidat | NOT RUN | Belum ada sesi QA Android dengan akun yang diizinkan. Tes otomatis scan, UI, riwayat, dan layanan lokal lulus. |

## Windows x64 release

Run feasibility pada kandidat `e211351` selesai **PASS** dalam 7 menit 12 detik. Pemeriksaan toolchain, SQLite FFI, runtime TFLite, inferensi native, build release, startup, bundling, dan upload artefak lulus. GitHub memberi peringatan deprecation Node.js 20 pada action cache yang dipakai workflow. Fallback chat dan resep Windows tercakup di tes otomatis. [GitHub Actions](https://github.com/TEGARWK/BananaLens/actions/runs/47843952632)

ZIP unduhan cocok dengan SHA-256 run. Seluruh 60 file cocok dengan manifest, termasuk DLL Flutter, SQLite dan TFLite, serta model. Pemeriksaan nilai key Gemini lama dan pola kredensial lulus. Probe TFLite menjalankan kedua model dalam isolate dan melepas interpreter. Fixture Cavendish terklasifikasi `ripe`, dan input korup ditangani. [Verifikasi ZIP](evidence/windows-bundle-verification.json) · [Bukti inferensi](evidence/windows-native-inference.json)

## Acceptance sebelum Owner Test

**P0 15/18 PASS. P1 3/4 PASS.**

| Prioritas | Kriteria | Status |
|---|---|---|
| P0 | Integrasi WO-002 aman | PASS |
| P0 | Dependency Firebase AI Logic ter-resolve | PASS |
| P0 | Build Android release | PASS |
| P0 | Implementasi Firebase AI Logic | PASS |
| P0 | App Check release | BLOCKED |
| P0 | Gemini Chat live di Android release | BLOCKED |
| P0 | Gemini Recipe live di Android release | BLOCKED |
| P0 | Fallback lokal | PASS otomatis |
| P0 | Persistensi riwayat Android | PASS Final QC-002 dan tes regresi |
| P0 | APK dan ZIP bebas key Gemini privat | PASS |
| P0 | Artefak bebas kredensial signing dan token debug App Check | PASS |
| P0 | Windows mempertahankan layanan lokal | PASS otomatis |
| P0 | Regresi Windows release | PASS |
| P0 | Flutter analyzer 0 issues | PASS |
| P0 | Automated tests | PASS 170/170 |
| P0 | Application ID dan version tetap | PASS |
| P0 | Billing tidak diaktifkan | PASS |
| P0 | Bukti implementasi AI untuk presentasi | PASS [Bukti implementasi](WO-002A_PRESENTATION_EVIDENCE.md) |
| P1 | Google Sign-In dengan akun di APK release | BLOCKED |
| P1 | Error handling AI | PASS otomatis |
| P1 | Panduan menonaktifkan AI | PASS |
| P1 | Dokumentasi batasan platform | PASS |
